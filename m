From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riseup-vpn: 0.21.11 -> 0.24.8
Date: Thu, 26 Sep 2024 05:58:00 +0000
Message-ID: <344549.rc1776426362@nixpkgs.nixlore.dev>
In-Reply-To: <344549.patch.a55d847171cc@nixpkgs.nixlore.dev>
References: <344549@nixpkgs.nixlore.dev> <344549.patch.a55d847171cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344549#discussion_r1776426362
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -13,32 +13,29 @@
> [...]
> +, qtwayland
>  , CoreFoundation
>  , Security
>  , provider ? "riseup"
>  }:
>  let
> -  version = "0.21.11";
> +  version = "0.24.5-unstable-2024-07-08";

```suggestion
  version = "0.24.8";
```
