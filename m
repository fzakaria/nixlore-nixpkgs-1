From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioq3-shareware: init
Date: Sun, 22 Jun 2025 07:03:42 +0000
Message-ID: <417792.rc2160243601@nixpkgs.nixlore.dev>
In-Reply-To: <417792.rc2156878866@nixpkgs.nixlore.dev>
References: <417792@nixpkgs.nixlore.dev> <417792.rc2156878866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417792#discussion_r2160243601
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -833,6 +833,12 @@ lib.mapAttrs mkLicense (
> [...]
>      };
>  
> +    quake3-point-release-eula = {
> +      fullName = "QUAKE III: ARENA Point Release EULA";
> +      url = "https://lvlworld.com/text/txt/point-release-EULA/essential";
> +      free = false;
> +    };
> +

Depends on the terms of the license. But even for most licenses where it is required we're not good about actually doing it in Nixpkgs.
