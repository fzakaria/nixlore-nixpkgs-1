From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Fri, 29 Aug 2025 12:43:26 +0000
Message-ID: <393287.rc2310068687@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2303147333@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2303147333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2310068687
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py

Makes sense! I had hoped, somebody might have gone through the troubles of testing Xen + NixOS already, but it's true that this would be a *much* bigger task.

NixOS VM tests are, regrettably, still tightly coupled with qemu atm.  

Good to merge when limine tests pass. Running nixpgks-review atm, but I got to leave office soon and it's somewhat compute intensive as all kinds of higher-level frameworks seem to have xen support. i.e. Vagrant, multipass, docker-machine, etc :D
