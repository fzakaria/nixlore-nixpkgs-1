From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird-bin: add 137.0.2 as thunderbird-latest-bin
Date: Sun, 16 Mar 2025 02:07:53 +0000
Message-ID: <390091.c2727126908@nixpkgs.nixlore.dev>
In-Reply-To: <390091@nixpkgs.nixlore.dev>
References: <390091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390091#issuecomment-2727126908
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I ignore nixpkgs-vet error?

> Run if result/bin/nixpkgs-vet --base "$target" .; then
> - Attribute `pkgs.thunderbird-esr-bin-unwrapped` is a new top-level package using `pkgs.callPackage ./pkgs/applications/networking/mailreaders/thunderbird-bin { /* ... */ }`.
>   Please define it in pkgs/by-name/th/thunderbird-esr-bin-unwrapped/package.nix instead.
>   See `pkgs/by-name/README.md` for more details.
>   Since the second `callPackage` argument is not `{ }`, the manual `callPackage` in pkgs/top-level/all-packages.nix is still needed.
> 
> - Attribute `pkgs.thunderbird-latest-bin-unwrapped` is a new top-level package using `pkgs.callPackage ./pkgs/applications/networking/mailreaders/thunderbird-bin { /* ... */ }`.
>   Please define it in pkgs/by-name/th/thunderbird-latest-bin-unwrapped/package.nix instead.
>   See `pkgs/by-name/README.md` for more details.
>   Since the second `callPackage` argument is not `{ }`, the manual `callPackage` in pkgs/top-level/all-packages.nix is still needed.
> 
> This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.
> To run locally: ./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git
> If you're having trouble, ping @NixOS/nixpkgs-vet
