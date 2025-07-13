From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: thin-provisioning-tools (cross-compilation)
Date: Sun, 13 Jul 2025 00:40:06 +0000
Message-ID: <424694.c3066302009@nixpkgs.nixlore.dev>
In-Reply-To: <424694@nixpkgs.nixlore.dev>
References: <424694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424694#issuecomment-3066302009
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't maintain the package, so I can't really help you.

Tested building it myself using
```
nix-build -A pkgsCross.aarch64-multiplatform.thin-provisioning-tools
```
and indeed, it fails.

I do not know how to fix these cross compilation issues, unfortunately.

Hopefully someone with more experience will stumble across this issue.

You could also try asking around the nix cross compiling Matrix channel (#cross-compiling:nixos.org)
