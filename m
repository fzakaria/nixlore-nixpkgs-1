From: "batonac" <batonac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: virtualbox-kvm
Date: Mon, 19 Feb 2024 21:56:53 +0000
Message-ID: <290039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290039
X-GitHub-Login: batonac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VirtualBox with KVM Backend. This enables the use of VirtualBox as a frontend to KVM, without the need for any VirtualBox-specific kernel modules.

From the README:

- VirtualBox can run in parallel to QEMU/KVM
- VirtualBox kernel driver (vboxdrv) is not required
- Modern virtualization features supported by KVM are automatically used (e.g. APICv)
- KVM is part of the Linux kernel and therefore always directly available with every kernel update

**Metadata**

* source URL: https://github.com/cyberus-technology/virtualbox-kvm
* license: gpl2+
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290039
