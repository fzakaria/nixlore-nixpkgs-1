From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: virtm
Date: Tue, 30 Jan 2024 12:16:55 +0000
Message-ID: <284989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284989
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I created nixos options to create services which configure virtual machines managed by libvirtd based on a zfs pool backend *in a configuration.nix*.

It has exactly the features I need, that is auto-generation of disks, including autopopulation from some (nix-generated) qemu image, connecting of block devices, pass-through of USB devices, attachment of network bridges and a couple things more.

This might be something worth integrating into nixos itself, but I don't have the time for it currently. So if somebody would wish to do it, here it is: https://github.com/k44t/virtm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284989
