From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Clear Linux
Date: Sun, 29 Oct 2023 08:39:25 +0000
Message-ID: <264128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264128
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Clear Linux produces an optimized kernel, that achieves in benchmark comparisons regularly the first place, when compared to other kernels. 

**Metadata**

* homepage URL: https://www.clearlinux.org/
* source URL: https://github.com/clearlinux-pkgs/linux
* license: gpl2
* platforms: linux

See this Arch [PKGBUILD](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=linux-clear), maybe you can gain some knowledge from it. 

The request for this package aims to build a generic x86_64 kernel.

I am interested building a Zen3 optimized variation (see the Arch build at line 20) 
for myself, and I can see other people doing the same for their sub-architecture. 

We could then further maintain those variations for the public by us self, once the general build is ready 🙂 👍🏻

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264128
