#!/usr/bin/env bash

echo "$(curl -s 'wttr.in/PondokKelapa?format=%c%t+%C' | tr -d '+')"
