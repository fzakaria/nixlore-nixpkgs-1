From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Tue, 18 Jun 2024 06:22:06 +0000
Message-ID: <317772.c2175161956@nixpkgs.nixlore.dev>
In-Reply-To: <317772@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#issuecomment-2175161956
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slick, thank you!

On Mon, Jun 17, 2024, at 7:37 PM, Tristan Ross wrote:
>
>
> @grahamc <https://github.com/grahamc> #320639 <https://github.com/NixOS/nixpkgs/pull/320639> fixes the issue, I am now able to get:
>
> `{"checks":{"aarch64-darwin":{"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"aarch64-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"armv6l-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"armv7l-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"i686-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"powerpc64le-linux":{"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"riscv64-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"x86_64-darwin":{"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}},"x86_64-linux":{"nixosSystemAcceptsLib":{"name":"nixos-system-nixos-24.11.20240617.dirty","type":"derivation"},"tarball":{"description":"Source distribution","name":"nixpkgs-tarball-24.11pre20240617.dirty","type":"derivation"}}},"htmlDocs":{"type":"unknown"},"legacyPackages":{"aarch64-darwin":{},"aarch64-linux":{},"armv6l-linux":{},"armv7l-linux":{},"i686-linux":{},"powerpc64le-linux":{},"riscv64-linux":{},"x86_64-darwin":{},"x86_64-linux":{}},"lib":{"type":"unknown"},"nixosModules":{"notDetected":{"type":"nixos-module"},"readOnlyPkgs":{"type":"nixos-module"}}}
`
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/pull/317772#issuecomment-2174626627>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAASXLBSAVZ3FPI6JO2GFF3ZH5XMHAVCNFSM6AAAAABI45V6XWVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDCNZUGYZDMNRSG4>.
> You are receiving this because you were mentioned.Message ID: ***@***.***>
>
