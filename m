From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: 3.9.1 -> 3.9.2
Date: Sun, 11 Feb 2024 21:58:31 +0000
Message-ID: <288130.rc1485672707@nixpkgs.nixlore.dev>
In-Reply-To: <288130.patch.69c531d2865e@nixpkgs.nixlore.dev>
References: <288130@nixpkgs.nixlore.dev> <288130.patch.69c531d2865e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288130#discussion_r1485672707
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -19,23 +19,17 @@
> [...]
>      repo = "luarocks";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-G6HDap3pspeQtGDBq+ukN7kftDaT/CozMVdYM60F6HI=";
> +    hash = "sha256-D5jH7QuPayDNskIhiPeqKzI9m33MjRjQ8ReghFIUlPo=";
>    };
>  
>    patches = [
>      ./darwin-3.7.0.patch

What does this patch do?
