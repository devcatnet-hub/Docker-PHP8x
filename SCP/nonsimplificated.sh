#!/bin/bash

ulimit -n 1024      # Limita a 1024 el número máximo de archivos que PHP puede abrir simultáneamente
ulimit -u 256       # Máximo 256 procesos por usuario
ulimit -m 524288    # Límite de memoria residente en KB (512 MB)
ulimit -c 0         # Deshabilitar core dumps (ahorra disco)
ulimit -l 64        # Memoria bloqueable máxima (64 KB)

/usr/sbin/sshd -D &
php -S 0.0.0.0:8000 -t /APP
