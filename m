From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: improve developer experience
Date: Wed, 20 Nov 2024 19:35:50 +0000
Message-ID: <356468.rc1850878405@nixpkgs.nixlore.dev>
In-Reply-To: <356468.rc1850827285@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev> <356468.rc1850827285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468#discussion_r1850878405
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -3,10 +3,12 @@
> [...]
>    nixos-rebuild,
> +  nixos-rebuild-ng,
>    python3,
> +  runCommand,
>    withNgSuffix ? true,
>  }:
> -python3.pkgs.buildPythonApplication {
> +python3.pkgs.buildPythonApplication rec {

Done.
