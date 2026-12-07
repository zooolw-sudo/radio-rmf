#!/bin/bash
# Uruchamia aplikację w emulatorze i zbiera dziennik (bez instalowania w prawdziwym urządzeniu).
API="$1"
OUT="out-$API"
mkdir -p "$OUT"
adb wait-for-device
adb shell getprop ro.build.version.release > "$OUT/android.txt"
adb install -r -g radio-rmf.apk > "$OUT/install.txt" 2>&1
cat "$OUT/install.txt"
adb logcat -c
adb shell am start -W -n pl.zooolw.radiormf/.MainActivity > "$OUT/start.txt" 2>&1
cat "$OUT/start.txt"
sleep 45
adb exec-out screencap -p > "$OUT/ekran.png"
(adb shell pidof pl.zooolw.radiormf || echo "PROCES NIE DZIALA") > "$OUT/proces.txt"
cat "$OUT/proces.txt"
adb shell dumpsys activity services pl.zooolw.radiormf > "$OUT/uslugi.txt" 2>&1
adb shell dumpsys media_session > "$OUT/media_session.txt" 2>&1
adb logcat -d -b crash > "$OUT/crash.txt" 2>&1
adb logcat -d -v time > "$OUT/logcat.txt" 2>&1
echo "--- crash ---"; cat "$OUT/crash.txt" | head -80
echo "--- aplikacja ---"; grep -iE "radiormf|AndroidRuntime|FATAL|ExoPlayer|chromium.*(error|Uncaught)" "$OUT/logcat.txt" | head -120
exit 0
