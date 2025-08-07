# Generador de Contraseñas en Ruby

Este es un script de línea de comandos (CLI) simple y potente escrito en Ruby para generar contraseñas seguras y personalizables.

## Características

*   **Longitud Personalizable:** Define la longitud exacta que necesitas para tu contraseña.
*   **Complejidad Variable:** Elige qué tipos de caracteres quieres incluir:
    *   Letras mayúsculas (`A-Z`)
    *   Letras minúsculas (`a-z`)
    *   Números (`0-9`)
    *   Símbolos (ej. `! @ # $ % & *`)
*   **Fácil de Usar:** Interfaz clara y directa a través de la línea de comandos.
*   **Sin Dependencias Externas:** Funciona con una instalación estándar de Ruby.

## Instalación

No se requiere un proceso de instalación complejo. Solo necesitas tener Ruby instalado en tu sistema.

1.  **Clona o descarga el repositorio:**
    ```bash
    git clone https://github.com/elkanika/Generador-de-Contrase-as
    cd Generador-de-Contrase-as
    ```

2.  **Asegúrate de tener Ruby:**
    Puedes verificar si tienes Ruby instalado con el siguiente comando:
    ```bash
    ruby -v
    ```
    Si no lo tienes, puedes descargarlo desde [ruby-lang.org](https://www.ruby-lang.org/es/documentation/installation/).

## Uso

El script se ejecuta directamente desde la terminal. La estructura básica del comando es:

```bash
ruby contraseñas.rb [longitud] [opciones]
```

*   `[longitud]`: (Obligatorio) Un número entero que define la cantidad de caracteres de la contraseña.
*   `[opciones]`: (Opcional) Banderas que especifican los tipos de caracteres a incluir.

### Ejemplos de Uso

*   **Generar una contraseña de 16 caracteres con todo incluido (comportamiento por defecto):**
    Si no especificas ninguna opción de caracteres, el script los incluirá todos.
    ```bash
    ruby contraseñas.rb 16
    ```
    Salida de ejemplo: `Su nueva contraseña es: K&p!wR8$zB*2j(sE`

*   **Generar una contraseña de 12 caracteres solo con minúsculas y números:**
    ```bash
    ruby contraseñas.rb 12 -m -n
    ```
    Salida de ejemplo: `Su nueva contraseña es: 4n8h2k9s1p0q`

*   **Generar una contraseña de 20 caracteres con mayúsculas y símbolos:**
    ```bash
    ruby contraseñas.rb 20 -M -s
    ```
    Salida de ejemplo: `Su nueva contraseña es: @(P]G!_Y{W>B$T/R&J%`

### Opciones Disponibles

Puedes combinar las siguientes banderas para definir la complejidad de la contraseña.

| Opción | Descripción                  |
| :----- | :--------------------------- |
| `-M`   | Incluir letras mayúsculas.   |
| `-m`   | Incluir letras minúsculas.   |
| `-n`   | Incluir números.             |
| `-s`   | Incluir símbolos.            |
| `-h`   | Muestra el menú de ayuda.    |

Para ver este menú de ayuda directamente desde la terminal, ejecuta:
```bash
ruby contraseñas.rb -h
```
