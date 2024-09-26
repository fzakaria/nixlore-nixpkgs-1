From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmake: 2.9.4 -> 2.9.5
Date: Thu, 26 Sep 2024 02:33:22 +0000
Message-ID: <343185.rc1776222922@nixpkgs.nixlore.dev>
In-Reply-To: <343185.patch.05866ec145bd@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev> <343185.patch.05866ec145bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185#discussion_r1776222922
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/xmake/default.nix b/pkgs/development/tools/build-managers/xmake/default.nix
> @@ -1,48 +1,29 @@
> [...]
> +  patches = [ ./0001-Fix-platform-compatibility-for-_os_find-and-_os_date.patch ];
>  
> -  strictDeps = true;
> -
> -  configureFlags = [ "--external=y" ];
> +  buildInputs =
> +    [
> +    ]

Remove empty brackets
