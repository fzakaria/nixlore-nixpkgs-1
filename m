From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Mon, 17 Jun 2024 23:37:17 +0000
Message-ID: <317772.c2174626627@nixpkgs.nixlore.dev>
In-Reply-To: <317772@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#issuecomment-2174626627
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc #320639 fixes the issue, I am now able to get:
```
{"checks":{"aarch64-darwin":{"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"aarch64-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"armv6l-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"armv7l-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"i686-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"powerpc64le-linux":{"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"riscv64-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"x86_64-darwin":{"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"x86_64-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}}},"htmlDocs":{"type":"unknown"},"legacyPackages":{"aarch64-darwin":{},"aarch64-linux":{},"armv6l-linux":{},"armv7l-linux":{},"i686-linux":{},"powerpc64le-linux":{},"riscv64-linux":{},"x86_64-darwin":{},"x86_64-linux":{}},"lib":{"type":"unknown"},"nixosModules":{"notDetected":{"type":"nixos-module"},"readOnlyPkgs":{"type":"nixos-module"}}}
```
