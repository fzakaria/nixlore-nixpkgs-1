From: "42willow" <42willow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: fix qt version incompatibility
Date: Tue, 14 Jan 2025 21:28:17 +0000
Message-ID: <372918.c2591135883@nixpkgs.nixlore.dev>
In-Reply-To: <372918@nixpkgs.nixlore.dev>
References: <372918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372918#issuecomment-2591135883
X-GitHub-Login: 42willow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it's just me, but I am having some troubles connecting to the laser from lightburn. This is also the case running the version in nixpkgs.

It connects successfully on windows. I'll try to debug this later when I have time

```bash
$ export QT_PLUGIN_PATH=""; export QML_IMPORT_PATH="";  ./result/bin/lightburn  
QApplication: invalid style override 'kvantum' passed, ignoring it.
	Available styles: Windows, Fusion
Using the core prefs dir
QMetaObject::connectSlotsByName: No matching signal for on_actionSettings_triggered()
QMetaObject::connectSlotsByName: No matching signal for on_actionEdit_GameControllers_triggered()
connected
qt.network.ssl: QSslSocket::connectToHostEncrypted: TLS initialization failed
QMetaObject::connectSlotsByName: No matching signal for on_lvDevices_rowsMoved()
Found port: PID 16385 VID 12346
Manufacturer: "Espressif Systems"
Product: "Espressif Device" on "ttyACM0"
attempting connection... 115200, DTR setting: false
Port open succeeded
opener
Wait for initial response...
$i response
"Vend: 0x1d6b  Prod: 0x0003"
"Vend: 0x1d6b  Prod: 0x0002"
"Vend: 0x1d6b  Prod: 0x0003"
"Vend: 0x06cb  Prod: 0x00bd"
"Vend: 0x04f2  Prod: 0xb67c"
"Vend: 0x056a  Prod: 0x51bd"
"Vend: 0x046d  Prod: 0xc53f"
"Vend: 0x303a  Prod: 0x4001"
"Vend: 0x8087  Prod: 0x0aaa"
"Vend: 0x1d6b  Prod: 0x0002"
```
![2025-01-15-082710_1920x1080_scrot](https://github.com/user-attachments/assets/27cb0cbb-f675-40c5-9910-832cd9e87a1a)
