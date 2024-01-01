From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Mon, 01 Jan 2024 16:36:15 +0000
Message-ID: <278050.rc1439056295@nixpkgs.nixlore.dev>
In-Reply-To: <278050.patch.40a57ba84bdd@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev> <278050.patch.40a57ba84bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#discussion_r1439056295
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sonarr/default.nix b/pkgs/servers/sonarr/default.nix
> @@ -1,12 +1,28 @@
> [...]
> -  version = "3.0.10.1567";
> +  version = "4.0.0.748";
>  
>    src = fetchurl {
> -    url = "https://download.sonarr.tv/v3/main/${version}/Sonarr.main.${version}.linux.tar.gz";
> -    hash = "sha256-6zdp/Bg+9pcrElW5neB+BC16Vn1VhTjhMRRIxGrKhxc=";
> +    url = "https://download.sonarr.tv/v4/main/${version}/Sonarr.main.${version}.${os}-${arch}.tar.gz";
> +    sha256 = hash;

nit: `inherit hash` instead?
