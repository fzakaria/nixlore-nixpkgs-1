From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 1.1.0 -> 1.2.0
Date: Tue, 24 Oct 2023 11:08:02 +0000
Message-ID: <262774.rc1369988131@nixpkgs.nixlore.dev>
In-Reply-To: <262774.rc1367939893@nixpkgs.nixlore.dev>
References: <262774@nixpkgs.nixlore.dev> <262774.rc1367939893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262774#discussion_r1369988131
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -61,9 +61,7 @@ rustPlatform.buildRustPackage rec {
>      rustc-wasm32.llvmPackages.lld
>    ];
>  
> -  buildInputs = [
> -    rust-jemalloc-sys-unprefixed

I updated the comment here to say that unprefixed variant is used in polkadot. It also fails to build if you try to use the prefixed version so not a lot a room for mistakes.
