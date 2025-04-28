From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please add configuration name customisation
Date: Mon, 28 Apr 2025 17:33:18 +0000
Message-ID: <402584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402584
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.loader.grub.configurationName allows one to change the beginning (?) of boot entries. Please add boot.loader.systemd.configurationName.

The reason is simple: boot entry names are basically useless for me, since they are so long, that the date is not even visible. Also when I connect to one of my VMs or boot from a usb drive the entries don't show any host identifier of any kind.

I want to adjust the prefix of the boot entries so that the information that is relevant for me appears there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402584
