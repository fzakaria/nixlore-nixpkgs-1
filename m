From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loopwm: 1.1.1 -> 1.2.0
Date: Sun, 19 Jan 2025 15:44:32 +0000
Message-ID: <371732.rc1921582050@nixpkgs.nixlore.dev>
In-Reply-To: <371732.patch.d5f1d13dc22b@nixpkgs.nixlore.dev>
References: <371732@nixpkgs.nixlore.dev> <371732.patch.d5f1d13dc22b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371732#discussion_r1921582050
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loopwm/package.nix b/pkgs/by-name/lo/loopwm/package.nix
> @@ -7,11 +7,11 @@
> [...]
> -  version = "1.1.1";
> +  version = "1.2.0";
>  
>    src = fetchurl {
>      url = "https://github.com/MrKai77/Loop/releases/download/${finalAttrs.version}/Loop.zip";
> -    hash = "sha256-eF8B4rmkyTtT0vWTcjdaNaWCHWSlPfS4uVV29L+wXiM=";
> +    hash = "sha256-MofFucp/GUquU7Bx4gePIWSSrAqFUf0q59IM8MgJIPs=";
>    };

why not fetchFromGitHub?
