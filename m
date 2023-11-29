From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifski: 1.13.0 -> 1.31.1
Date: Wed, 29 Nov 2023 05:11:00 +0000
Message-ID: <270780.rc1408749698@nixpkgs.nixlore.dev>
In-Reply-To: <270780.rc1408746475@nixpkgs.nixlore.dev>
References: <270780@nixpkgs.nixlore.dev> <270780.rc1408746475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270780#discussion_r1408749698
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gifski/default.nix b/pkgs/tools/graphics/gifski/default.nix
> @@ -7,13 +7,13 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "gifski";
> -  version = "1.13.0";
> +  version = "1.31.1";

> btw, I think upstream tagged it incorrectly, it should be `1.13.1` [ImageOptim/gifski@`1.31.1`/Cargo.toml#L13](https://github.com/ImageOptim/gifski/blob/1.31.1/Cargo.toml?rgh-link-date=2023-11-29T05%3A05%3A51Z#L13)

Nice catch! #270819
