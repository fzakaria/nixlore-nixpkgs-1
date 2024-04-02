From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Config update request: amdgpu-pro with newer Kernel
Date: Tue, 02 Apr 2024 14:08:27 +0000
Message-ID: <300960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300960
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

I would install the amdgpu-pro driver on my laptop, but I do not want to use the kernel 5.10. Maybe this could be updated so that the kernel 6.6 (newest LTS) or newer could be used with the amdgpu-pro driver. 
The kernel Packages exists but the option:
```nix
services.xserver.videoDrivers = [ "amdgpu-pro" ];
```
still uses the Kernel 5.10. This is [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/amdgpu-pro.nix) defined.

**Metadata**

* description: AMDGPU-PRO drivers
*  homepage: https://www.amd.com/en/support
* license: unfree
* platforms: linux
* Maintainer: @corngood @nikstur 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300960
