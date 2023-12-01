From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] In-kernel Rust on Linux (Optional)
Date: Fri, 01 Dec 2023 10:44:50 +0000
Message-ID: <271222.rc1411924910@nixpkgs.nixlore.dev>
In-Reply-To: <271222.rc1411502350@nixpkgs.nixlore.dev>
References: <271222@nixpkgs.nixlore.dev> <271222.rc1411502350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271222#discussion_r1411924910
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/bindgen/unwrapped.nix b/pkgs/development/tools/rust/bindgen/unwrapped.nix
> @@ -7,15 +7,15 @@ let
>    rustfmt-nightly = rustfmt.override { asNightly = true; };
>  in rustPlatform.buildRustPackage rec {
>    pname = "rust-bindgen-unwrapped";
> -  version = "0.66.1";
> +  version = "0.69.1";

I've opened #271407.
