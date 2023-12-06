From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.2 -> 0.2.5
Date: Wed, 06 Dec 2023 14:33:20 +0000
Message-ID: <272218.rc1417422490@nixpkgs.nixlore.dev>
In-Reply-To: <272218.patch.3d3a4f69bb9b@nixpkgs.nixlore.dev>
References: <272218@nixpkgs.nixlore.dev> <272218.patch.3d3a4f69bb9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272218#discussion_r1417422490
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-leptos/default.nix b/pkgs/development/tools/rust/cargo-leptos/default.nix
> @@ -30,9 +29,7 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = optionals (!isDarwin) [ pkg-config ];

This can also be dropped, it was used only for openssl.
