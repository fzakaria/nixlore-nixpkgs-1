From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/binfmt: cannot build NixOS with boot.binfmt.preferStaticEmulators on aarch64
Date: Fri, 16 May 2025 11:44:24 +0000
Message-ID: <392673.c2886488689@nixpkgs.nixlore.dev>
In-Reply-To: <392673@nixpkgs.nixlore.dev>
References: <392673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392673#issuecomment-2886488689
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Cryolitia Update: ceph build (dependency of qemu-*) breaks. Now building with `interpreter = "${(pkgs-patched.pkgsStatic.qemu-user.override {cephSupport = false;})}/bin/qemu-aarch64";` and similar overrides at every qemu mention.

EDIT: Successfully finished. Thank you very much!
