#!/usr/bin/env bash
echo "=== ObsidianSys Android ADB Device Inspector ==="
if ! command -v adb >/dev/null 2>&1; then
  echo "ADB not installed. Install with: sudo apt install adb"
  exit 1
fi
adb devices -l
echo "Model        : $(adb shell getprop ro.product.model 2>/dev/null)"
echo "Android Ver  : $(adb shell getprop ro.build.version.release 2>/dev/null)"
echo "Security Patch: $(adb shell getprop ro.build.version.security_patch 2>/dev/null)"
echo "CPU ABI      : $(adb shell getprop ro.product.cpu.abi 2>/dev/null)"
