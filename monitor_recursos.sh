#!/bin/bash

# Tarea 3 - Scripts de monitoreo de recursos en S.O. Linux
# Monitorea CPU, RAM y DISCO cada 60s durante 5 minutos
# y guarda los datos en un archivo de texto plano.

INTERVALO=60          # segundos entre mediciones
MUESTRAS=5            # 5 minutos / 60s = 5 muestras
SALIDA="recursos.txt" # archivo de salida

# Encabezado de la tabla
echo "Tiempo(s) CPU_Libre(%) Mem_Libre(%) Disco_Libre(%)" > "$SALIDA"

for ((i=1; i<=MUESTRAS; i++)); do
    # Tiempo transcurrido
    tiempo=$((i * INTERVALO))

    ########################
    # 1) CPU libre total
    ########################
    cpu_idle=$(top -bn1 | grep "Cpu(s)" | \
        awk -F',' '{
            for(i=1;i<=NF;i++){
                if($i ~ /id/){
                    split($i,a," ");
                    print a[1];
                    break;
                }
            }
        }')

    cpu_libre="$cpu_idle"

    ########################
    # 2) Memoria libre
    ########################
    read mem_total mem_usada mem_libre <<< $( \
        free -m | awk 'NR==2 {print $2" "$3" "$4}' )

    mem_libre_pct=$(awk -v total="$mem_total" \
                         -v libre="$mem_libre" \
        'BEGIN { printf "%.2f", (libre*100)/total }')

    ########################
    # 3) Disco libre (partición raíz /)
    ########################
    read disk_total disk_usado disk_libre <<< $( \
        df -m / | awk 'NR==2 {print $2" "$3" "$4}' )

    disk_libre_pct=$(awk -v total="$disk_total" \
                          -v libre="$disk_libre" \
        'BEGIN { printf "%.2f", (libre*100)/total }')

    ########################
    # 4) Guardar datos en el archivo
    ########################
    echo "$tiempo $cpu_libre $mem_libre_pct $disk_libre_pct" \
        >> "$SALIDA"

    if [ $i -lt $MUESTRAS ]; then
        sleep "$INTERVALO"
    fi
done
