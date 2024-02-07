From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.swoole: 5.0.3 -> 5.1.2
Date: Wed, 07 Feb 2024 18:37:27 +0000
Message-ID: <275176.rc1481923777@nixpkgs.nixlore.dev>
In-Reply-To: <275176.patch.c89e846875d2@nixpkgs.nixlore.dev>
References: <275176@nixpkgs.nixlore.dev> <275176.patch.c89e846875d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275176#discussion_r1481923777
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/swoole/default.nix b/pkgs/development/php-packages/swoole/default.nix
> @@ -10,9 +18,19 @@ in buildPecl {
>      owner = "swoole";
>      repo = "swoole-src";
>      rev = "v${version}";
> -    sha256 = "sha256-xadseYMbA+llzTf9JFIitJK2iR0dN8vAjv3n9/e7FGs=";
> +    hash = "sha256-xadseYMbA+llzTf9JFIitJK2iR0dN8vAjv3n9/e7FGs=";

The patch applies only because you did not bump the hash here so you are still building 5.0.3.
