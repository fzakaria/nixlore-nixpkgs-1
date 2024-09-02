From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modrinth-app: 0.7.1 -> 0.8.2
Date: Mon, 02 Sep 2024 15:06:05 +0000
Message-ID: <336494.rc1741047726@nixpkgs.nixlore.dev>
In-Reply-To: <336494.patch.6fa0069c64cb@nixpkgs.nixlore.dev>
References: <336494@nixpkgs.nixlore.dev> <336494.patch.6fa0069c64cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336494#discussion_r1741047726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
> @@ -33,38 +34,55 @@ symlinkJoin rec {
> [...]
>        ''}
>      )
>  
>      wrapGAppsHook
>    '';
>  
> -  inherit (modrinth-app-unwrapped) meta;
> +  meta = {

IMO I would just keep inheriting meta and filter out what we don't want to not forget something
