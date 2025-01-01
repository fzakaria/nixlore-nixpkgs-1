From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tasmota: add auto-generated files
Date: Wed, 01 Jan 2025 13:05:27 +0000
Message-ID: <369949.patch.8107b23054ae@nixpkgs.nixlore.dev>
In-Reply-To: <369949@nixpkgs.nixlore.dev>
References: <369949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369949/commits/8107b23054aefc739c626323285214dd10205f15
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using update.py added in previous commit
---
 .../packages/framework-arduino-ITEAD/.piopm   | 12 +++
 .../packages/framework-arduino-solo1/.piopm   | 12 +++
 .../framework-arduinoespressif32/.piopm       | 12 +++
 .../framework-arduinoespressif8266/.piopm     | 12 +++
 .../packages/tool-esptoolpy/.piopm            | 12 +++
 .../packages/tool-mklittlefs/.piopm           | 12 +++
 .../packages/tool-riscv32-esp-elf-gdb/.piopm  | 12 +++
 .../.platformio/packages/tool-scons/.piopm    | 12 +++
 .../packages/tool-xtensa-esp-elf-gdb/.piopm   | 12 +++
 .../packages/toolchain-riscv32-esp/.piopm     | 12 +++
 .../packages/toolchain-xtensa-esp-elf/.piopm  | 12 +++
 .../packages/toolchain-xtensa/.piopm          | 12 +++
 .../.platformio/platforms/espressif32/.piopm  | 12 +++
 .../platforms/espressif8266/.piopm            | 12 +++
 pkgs/by-name/ta/tasmota/flavors.json          | 91 +++++++++++++++++++
 pkgs/by-name/ta/tasmota/generic.nix           |  2 +-
 pkgs/by-name/ta/tasmota/hashes.json           | 62 +++++++++++++
 17 files changed, 322 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduino-ITEAD/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduino-solo1/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduinoespressif32/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduinoespressif8266/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/tool-esptoolpy/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/tool-mklittlefs/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/tool-riscv32-esp-elf-gdb/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/tool-scons/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/tool-xtensa-esp-elf-gdb/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-riscv32-esp/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-xtensa-esp-elf/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-xtensa/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/platforms/espressif32/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/.platformio/platforms/espressif8266/.piopm
 create mode 100644 pkgs/by-name/ta/tasmota/flavors.json
 create mode 100644 pkgs/by-name/ta/tasmota/hashes.json

diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduino-ITEAD/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduino-ITEAD/.piopm
new file mode 100644
index 000000000000..43d930251108
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduino-ITEAD/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "framework-arduino-ITEAD",
+  "version": "3.1.0+sha.35321e8b",
+  "spec": {
+    "owner": "tasmota",
+    "id": null,
+    "name": "framework-arduino-ITEAD",
+    "requirements": null,
+    "uri": "https://github.com/tasmota/arduino-esp32/releases/download/3.1.0.241206/framework-arduinoespressif32-ITEAD.zip"
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduino-solo1/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduino-solo1/.piopm
new file mode 100644
index 000000000000..a4b3c04dda3c
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduino-solo1/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "framework-arduino-solo1",
+  "version": "3.1.0+sha.35321e8b",
+  "spec": {
+    "owner": "tasmota",
+    "id": null,
+    "name": "framework-arduino-solo1",
+    "requirements": null,
+    "uri": "https://github.com/tasmota/arduino-esp32/releases/download/3.1.0.241206/framework-arduinoespressif32-solo1.zip"
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduinoespressif32/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduinoespressif32/.piopm
new file mode 100644
index 000000000000..0c90a77ccba9
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduinoespressif32/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "framework-arduinoespressif32",
+  "version": "3.1.0+sha.35321e8b",
+  "spec": {
+    "owner": "tasmota",
+    "id": null,
+    "name": "framework-arduinoespressif32",
+    "requirements": null,
+    "uri": "https://github.com/tasmota/arduino-esp32/releases/download/3.1.0.241206/framework-arduinoespressif32.zip"
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduinoespressif8266/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduinoespressif8266/.piopm
new file mode 100644
index 000000000000..e41633ad2ada
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/framework-arduinoespressif8266/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "framework-arduinoespressif8266",
+  "version": "2.7.8",
+  "spec": {
+    "owner": "tasmota",
+    "id": null,
+    "name": "framework-arduinoespressif8266",
+    "requirements": null,
+    "uri": "https://github.com/tasmota/Arduino/releases/download/2.7.8/esp8266-2.7.8.zip"
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/tool-esptoolpy/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/tool-esptoolpy/.piopm
new file mode 100644
index 000000000000..6d44415a4bd6
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/tool-esptoolpy/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "tool-esptoolpy",
+  "version": "4.8.4",
+  "spec": {
+    "owner": "tasmota",
+    "id": null,
+    "name": "tool-esptoolpy",
+    "requirements": null,
+    "uri": "https://github.com/tasmota/esptool/releases/download/v4.8.4/esptool.zip"
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/tool-mklittlefs/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/tool-mklittlefs/.piopm
new file mode 100644
index 000000000000..56c7330dc3db
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/tool-mklittlefs/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "tool-mklittlefs",
+  "version": "3.2.0",
+  "spec": {
+    "owner": "tasmota",
+    "id": 16072,
+    "name": "tool-mklittlefs",
+    "requirements": null,
+    "uri": null
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/tool-riscv32-esp-elf-gdb/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/tool-riscv32-esp-elf-gdb/.piopm
new file mode 100644
index 000000000000..7c1e004f906a
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/tool-riscv32-esp-elf-gdb/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "tool-riscv32-esp-elf-gdb",
+  "version": "14.2.0+20240403",
+  "spec": {
+    "owner": "platformio",
+    "id": 17548,
+    "name": "tool-riscv32-esp-elf-gdb",
+    "requirements": null,
+    "uri": null
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/tool-scons/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/tool-scons/.piopm
new file mode 100644
index 000000000000..d98bb41452eb
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/tool-scons/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "tool-scons",
+  "version": "4.40801.0",
+  "spec": {
+    "owner": "platformio",
+    "id": 8192,
+    "name": "tool-scons",
+    "requirements": null,
+    "uri": null
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/tool-xtensa-esp-elf-gdb/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/tool-xtensa-esp-elf-gdb/.piopm
new file mode 100644
index 000000000000..fd9789a9dba3
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/tool-xtensa-esp-elf-gdb/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "tool-xtensa-esp-elf-gdb",
+  "version": "14.2.0+20240403",
+  "spec": {
+    "owner": "platformio",
+    "id": 17547,
+    "name": "tool-xtensa-esp-elf-gdb",
+    "requirements": null,
+    "uri": null
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-riscv32-esp/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-riscv32-esp/.piopm
new file mode 100644
index 000000000000..799c5a68d036
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-riscv32-esp/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "toolchain-riscv32-esp",
+  "version": "13.2.0+20240530",
+  "spec": {
+    "owner": "platformio",
+    "id": 16927,
+    "name": "toolchain-riscv32-esp",
+    "requirements": null,
+    "uri": null
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-xtensa-esp-elf/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-xtensa-esp-elf/.piopm
new file mode 100644
index 000000000000..a859792e51af
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-xtensa-esp-elf/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "toolchain-xtensa-esp-elf",
+  "version": "13.2.0+20240530",
+  "spec": {
+    "owner": "platformio",
+    "id": 17066,
+    "name": "toolchain-xtensa-esp-elf",
+    "requirements": null,
+    "uri": null
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-xtensa/.piopm b/pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-xtensa/.piopm
new file mode 100644
index 000000000000..fea8b1e7d6cd
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/packages/toolchain-xtensa/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "tool",
+  "name": "toolchain-xtensa",
+  "version": "2.40802.200502",
+  "spec": {
+    "owner": "platformio",
+    "id": 8221,
+    "name": "toolchain-xtensa",
+    "requirements": null,
+    "uri": null
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/platforms/espressif32/.piopm b/pkgs/by-name/ta/tasmota/.platformio/platforms/espressif32/.piopm
new file mode 100644
index 000000000000..490d0a5e3a73
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/platforms/espressif32/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "platform",
+  "name": "espressif32",
+  "version": "2024.12.30",
+  "spec": {
+    "owner": null,
+    "id": null,
+    "name": "platform-espressif32",
+    "requirements": null,
+    "uri": "https://github.com/tasmota/platform-espressif32/releases/download/2024.12.30/platform-espressif32.zip"
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/.platformio/platforms/espressif8266/.piopm b/pkgs/by-name/ta/tasmota/.platformio/platforms/espressif8266/.piopm
new file mode 100644
index 000000000000..cf955c4c9234
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/.platformio/platforms/espressif8266/.piopm
@@ -0,0 +1,12 @@
+{
+  "type": "platform",
+  "name": "espressif8266",
+  "version": "2024.9.0",
+  "spec": {
+    "owner": null,
+    "id": null,
+    "name": "platform-espressif8266",
+    "requirements": null,
+    "uri": "https://github.com/tasmota/platform-espressif8266/releases/download/2024.09.00/platform-espressif8266.zip"
+  }
+}
diff --git a/pkgs/by-name/ta/tasmota/flavors.json b/pkgs/by-name/ta/tasmota/flavors.json
new file mode 100644
index 000000000000..3d6a07eb94d1
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/flavors.json
@@ -0,0 +1,91 @@
+[
+  "tasmota",
+  "tasmota-4M",
+  "tasmota-AD",
+  "tasmota-AF",
+  "tasmota-BG",
+  "tasmota-BR",
+  "tasmota-CN",
+  "tasmota-CZ",
+  "tasmota-DE",
+  "tasmota-ES",
+  "tasmota-FR",
+  "tasmota-FY",
+  "tasmota-GR",
+  "tasmota-HE",
+  "tasmota-HU",
+  "tasmota-IT",
+  "tasmota-KO",
+  "tasmota-NL",
+  "tasmota-PL",
+  "tasmota-PT",
+  "tasmota-RO",
+  "tasmota-RU",
+  "tasmota-SE",
+  "tasmota-SK",
+  "tasmota-TR",
+  "tasmota-TW",
+  "tasmota-UK",
+  "tasmota-VN",
+  "tasmota-display",
+  "tasmota-ir",
+  "tasmota-knx",
+  "tasmota-lite",
+  "tasmota-minimal",
+  "tasmota-sensors",
+  "tasmota-zbbridge",
+  "tasmota-zigbee",
+  "tasmota32",
+  "tasmota32-AD",
+  "tasmota32-AF",
+  "tasmota32-BG",
+  "tasmota32-BR",
+  "tasmota32-CN",
+  "tasmota32-CZ",
+  "tasmota32-DE",
+  "tasmota32-ES",
+  "tasmota32-FR",
+  "tasmota32-FY",
+  "tasmota32-GR",
+  "tasmota32-HE",
+  "tasmota32-HU",
+  "tasmota32-IT",
+  "tasmota32-KO",
+  "tasmota32-NL",
+  "tasmota32-PL",
+  "tasmota32-PT",
+  "tasmota32-RO",
+  "tasmota32-RU",
+  "tasmota32-SE",
+  "tasmota32-SK",
+  "tasmota32-TR",
+  "tasmota32-TW",
+  "tasmota32-UK",
+  "tasmota32-VN",
+  "tasmota32-bluetooth",
+  "tasmota32-display",
+  "tasmota32-ir",
+  "tasmota32-lvgl",
+  "tasmota32-nspanel",
+  "tasmota32-safeboot",
+  "tasmota32-webcam",
+  "tasmota32-zbbrdgpro",
+  "tasmota32_base",
+  "tasmota32c2",
+  "tasmota32c2-safeboot",
+  "tasmota32c3",
+  "tasmota32c3-safeboot",
+  "tasmota32c3ser-safeboot",
+  "tasmota32c6",
+  "tasmota32c6-safeboot",
+  "tasmota32c6ser-safeboot",
+  "tasmota32s2",
+  "tasmota32s2-safeboot",
+  "tasmota32s2cdc",
+  "tasmota32s2cdc-safeboot",
+  "tasmota32s3",
+  "tasmota32s3-safeboot",
+  "tasmota32s3ser-safeboot",
+  "tasmota32solo1",
+  "tasmota32solo1-safeboot"
+]
diff --git a/pkgs/by-name/ta/tasmota/generic.nix b/pkgs/by-name/ta/tasmota/generic.nix
index e865ad51abea..6b9078b7c7ae 100644
--- a/pkgs/by-name/ta/tasmota/generic.nix
+++ b/pkgs/by-name/ta/tasmota/generic.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = "Alternative firmware for ESP8266 and ESP32 based devices with easy configuration using webUI, OTA updates, automation using timers or rules, expandability and entirely local control over MQTT, HTTP, Serial or KNX";
     homepage = "https://tasmota.github.io/docs/";
     license = lib.licenses.gpl3;
-    maintainers = with stdenv.lib.maintainers; [ davhau ];
+    maintainers = with lib.maintainers; [ davhau ];
     platforms = [ "x86_64-linux" ];
   };
 })
diff --git a/pkgs/by-name/ta/tasmota/hashes.json b/pkgs/by-name/ta/tasmota/hashes.json
new file mode 100644
index 000000000000..8e6b69d80140
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/hashes.json
@@ -0,0 +1,62 @@
+{
+  "packages": {
+    "toolchain-xtensa": {
+      "hash": "sha256:1jqg78ich1anxilj80fw0hn67hpfvri59sw8g0mrbyhxq25ydxci",
+      "url": "https://dl.registry.platformio.org/download/platformio/tool/toolchain-xtensa/2.40802.200502/toolchain-xtensa-linux_x86_64-2.40802.200502.tar.gz"
+    },
+    "framework-arduinoespressif8266": {
+      "hash": "sha256:1jpdfya64hrf3br2h83127x6f5jxlbgq67brw13zzshmgjpwi1yi",
+      "url": "https://github.com/tasmota/Arduino/releases/download/2.7.8/esp8266-2.7.8.zip"
+    },
+    "tool-scons": {
+      "hash": "sha256:0r4hsyqafp1cigk84ygghdxdk2icxgi3f1l2bqqwgp4jim0b3959",
+      "url": "https://dl.registry.platformio.org/download/platformio/tool/tool-scons/4.40801.0/tool-scons-4.40801.0.tar.gz"
+    },
+    "framework-arduinoespressif32": {
+      "hash": "sha256:01jl3gyzykz7z0kklq0clg6avx4fhi80vnpq39fkjivgnbj4xngw",
+      "url": "https://github.com/tasmota/arduino-esp32/releases/download/3.1.0.241206/framework-arduinoespressif32.zip"
+    },
+    "toolchain-xtensa-esp-elf": {
+      "hash": "sha256:0gs62h91igg0d09xi4dkwb652kxmgfsrb34fpcw8ms1dwzfwvzxm",
+      "url": "https://dl.registry.platformio.org/download/platformio/tool/toolchain-xtensa-esp-elf/13.2.0+20240530/toolchain-xtensa-esp-elf-linux_x86_64-13.2.0+20240530.tar.gz"
+    },
+    "tool-xtensa-esp-elf-gdb": {
+      "hash": "sha256:0q16wscmsg20bg3vnjzjcyl82gn0f7mryznfw0i896g423dviv35",
+      "url": "https://dl.registry.platformio.org/download/platformio/tool/tool-xtensa-esp-elf-gdb/14.2.0+20240403/tool-xtensa-esp-elf-gdb-linux_x86_64-14.2.0+20240403.tar.gz"
+    },
+    "tool-riscv32-esp-elf-gdb": {
+      "hash": "sha256:16sbankd8gi9yjrndm8n677ag0y7wfw4dmdwfkdqcg6mdafi01fx",
+      "url": "https://dl.registry.platformio.org/download/platformio/tool/tool-riscv32-esp-elf-gdb/14.2.0+20240403/tool-riscv32-esp-elf-gdb-linux_x86_64-14.2.0+20240403.tar.gz"
+    },
+    "tool-mklittlefs": {
+      "hash": "sha256:0l18n8fp28pm4ycb0wz8dgg44dn4h9rijz46z2zhv1wg0hlvan03",
+      "url": "https://dl.registry.platformio.org/download/tasmota/tool/tool-mklittlefs/3.2.0/tool-mklittlefs-linux_x86_64-3.2.0.tar.gz"
+    },
+    "framework-arduino-solo1": {
+      "hash": "sha256:027n9y3bgync68g5xj7i1bxgxcw5ld1j9xr58a3z6rzsyvk1h7yr",
+      "url": "https://github.com/tasmota/arduino-esp32/releases/download/3.1.0.241206/framework-arduinoespressif32-solo1.zip"
+    },
+    "toolchain-riscv32-esp": {
+      "hash": "sha256:1vwy7g7ach4db5zj6d3rdwqxf61jaklz9wirhyk93sp9gyfh8k76",
+      "url": "https://dl.registry.platformio.org/download/platformio/tool/toolchain-riscv32-esp/13.2.0+20240530/toolchain-riscv32-esp-linux_x86_64-13.2.0+20240530.tar.gz"
+    },
+    "framework-arduino-ITEAD": {
+      "hash": "sha256:14gn8pp281m2i27sh235y5m893bxpz3c2av62b6q5k45swlaq1rb",
+      "url": "https://github.com/tasmota/arduino-esp32/releases/download/3.1.0.241206/framework-arduinoespressif32-ITEAD.zip"
+    },
+    "tool-esptoolpy": {
+      "hash": "sha256:166mn7ra5axpmc0bd22csw7nmr84kpxdvm6a637avnk5l497fgxk",
+      "url": "https://github.com/tasmota/esptool/releases/download/v4.8.4/esptool.zip"
+    }
+  },
+  "platforms": {
+    "espressif8266": {
+      "hash": "sha256:1yj232pl9kqwq5dmflzdv28l4g7pfqk14xnkry0wbxv8vglbbgrm",
+      "url": "https://github.com/tasmota/platform-espressif8266/releases/download/2024.09.00/platform-espressif8266.zip"
+    },
+    "espressif32": {
+      "hash": "sha256:1cx9dy847pn2lm1g4134wdaxb9gy02nwp39w13nbm54ldvqkqnld",
+      "url": "https://github.com/tasmota/platform-espressif32/releases/download/2024.12.30/platform-espressif32.zip"
+    }
+  }
+}
