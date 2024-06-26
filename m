From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.94.1 -> 0.95.0
Date: Wed, 26 Jun 2024 10:29:22 +0000
Message-ID: <322608.rc1654553107@nixpkgs.nixlore.dev>
In-Reply-To: <322608.patch.9050404e910e@nixpkgs.nixlore.dev>
References: <322608@nixpkgs.nixlore.dev> <322608.patch.9050404e910e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322608#discussion_r1654553107
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -13,9 +13,7 @@
>  , Security
>  , nghttp2
>  , libgit2
> -# string interpolation dependends on a date that is erroring out
> -# this will be fixed in releases after 0.90.1
> -, doCheck ? false
> +, doCheck ? true

Seems to me that we should remove this argument entirely now.
