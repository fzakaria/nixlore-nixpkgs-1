From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: purge minor versions, add autoupdate, and fix audio
Date: Mon, 18 Nov 2024 00:43:34 +0000
Message-ID: <356659.rc1845713612@nixpkgs.nixlore.dev>
In-Reply-To: <356659.patch.f5df5eaba649@nixpkgs.nixlore.dev>
References: <356659@nixpkgs.nixlore.dev> <356659.patch.f5df5eaba649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356659#discussion_r1845713612
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/legends-browser/default.nix b/pkgs/games/dwarf-fortress/legends-browser/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    name = "legends-browser-${version}";
> -  version = "1.17.1";
> +  version = "1.19.2";
>  
>    jar = fetchurl {
>      url = "https://github.com/robertjanetzko/LegendsBrowser/releases/download/${version}/legendsbrowser-${version}.jar";
> -    sha256 = "05b4ksbl4481rh3ykfirbp6wvxhppcd5mvclhn9995gsrcaj8gx9";
> +    sha256 = "sha256-jkv7InwaRn0K3VAa0LqkYpH6TnrT/tGYBtbvNGM6t98=";

hash
