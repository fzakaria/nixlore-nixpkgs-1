From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 1.7.1 -> 1.7.4
Date: Thu, 26 Sep 2024 03:57:38 +0000
Message-ID: <344530.rc1776320845@nixpkgs.nixlore.dev>
In-Reply-To: <344530.patch.b0976a6035bf@nixpkgs.nixlore.dev>
References: <344530@nixpkgs.nixlore.dev> <344530.patch.b0976a6035bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344530#discussion_r1776320845
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
> @@ -13,16 +13,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "maturin";
> -  version = "1.7.1";
> +  version = "1.7.3";

```suggestion
  version = "1.7.4";
```
