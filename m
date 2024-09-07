From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update riseup-vpn: 0.21.11 -> 0.24.5-unstable-2024-07-08
Date: Sat, 07 Sep 2024 14:46:34 +0000
Message-ID: <327838.rc1748241109@nixpkgs.nixlore.dev>
In-Reply-To: <327838@nixpkgs.nixlore.dev>
References: <327838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327838#discussion_r1748241109
X-GitHub-Login: Aleksanaa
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
> +  version = "git";

https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
