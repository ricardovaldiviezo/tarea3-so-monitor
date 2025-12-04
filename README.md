# Tarea 3 - Monitoreo de recursos en Linux (Sistemas Operativos)

Autor: **Ricardo Valdiviezo**  
Correo institucional: `ricardo.valdiviezo@ucuenca.edu.ec`  

Este repositorio contiene el desarrollo de la **Tarea 3** de la asignatura de **Sistemas Operativos**, cuyo objetivo es
monitorear el uso de **CPU**, **memoria RAM** y **disco** en un sistema Linux, utilizando un script en `bash` y los
comandos `top`, `free` y `df`.

---

## Contenido del repositorio

- `monitor_recursos.sh`: script en bash que:
  - Ejecuta mediciones cada 60 segundos.
  - Registra 5 muestras (5 minutos).
  - Obtiene:
    - Porcentaje de CPU libre (a partir del campo `%id` de la línea `Cpu(s)` de `top`).
    - Porcentaje de memoria libre (a partir de `free -m`).
    - Porcentaje de disco libre (a partir de `df -m /`).
  - Guarda los datos en un archivo de texto plano.

- `recursos.txt`: archivo generado por el script con el siguiente formato:

  ```text
  Tiempo(s) CPU_Libre(%) Mem_Libre(%) Disco_Libre(%)
  60        ...
  120       ...
  180       ...
  240       ...
  300       ...
