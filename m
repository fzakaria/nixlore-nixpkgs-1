From: "A1ca7raz" <A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmlive: rollback ffmpeg and add mime desktop
Date: Tue, 25 Feb 2025 11:07:35 +0000
Message-ID: <384589.rc1969550600@nixpkgs.nixlore.dev>
In-Reply-To: <384589.rc1968488774@nixpkgs.nixlore.dev>
References: <384589@nixpkgs.nixlore.dev> <384589.rc1968488774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384589#discussion_r1969550600
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
> @@ -2,14 +2,22 @@
> [...]
> -  ffmpeg,
> +  ffmpeg_6,
>    nodejs,
>  }:
>  
> +let
> +  desktop = fetchurl {
> +    url = "https://github.com/THMonster/Revda/blob/e1c236f6f940443419b6202735b6f8a0c9cdbe8b/misc/dmlive-mime.desktop";

It works with extra browser extension, according to https://github.com/THMonster/Revda/wiki/2-%E8%BF%9B%E9%98%B6%E7%94%A8%E6%B3%95#%E6%B5%8F%E8%A7%88%E5%99%A8%E6%8F%92%E4%BB%B6
Revda is not necessary.
