From: "lucasMontenegro" <lucasMontenegro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 23.05 and 23.11 missing firmware (rtl8168h-2.fw)
Date: Sun, 24 Dec 2023 22:05:37 +0000
Message-ID: <276555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276555
X-GitHub-Login: lucasMontenegro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I tried installing NixOS 23.05 and 23.11 from `netboot.xyz` but the booting process hangs after setting up the network interfaces. The machine is not completely frozen since I'm able to reboot by pressing `Ctrl+Alt+Del`. The screen shows several messages including one that says `Unable to load firmware rtl_nic/rtl8168h-2.fw`.

NixOS 22.11 is able boot and show a working shell shortly after the initrd finishes downloading.

### Steps To Reproduce
Boot using `netboot.xyz` and attempt to boot NixOS from the menu.

### Additional context
I have a desktop pc with a Gigabyte motherboard booting from ethernet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276555
