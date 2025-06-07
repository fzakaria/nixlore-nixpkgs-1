From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.bubble-card: 2.4.0 -> 3.0.0-beta.9
Date: Sat, 07 Jun 2025 21:43:03 +0000
Message-ID: <414812.rc2134174658@nixpkgs.nixlore.dev>
In-Reply-To: <414812.rc2134113425@nixpkgs.nixlore.dev>
References: <414812@nixpkgs.nixlore.dev> <414812.rc2134113425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414812#discussion_r2134174658
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
> @@ -1,22 +1,24 @@
> [...]
> +    hash = "sha256-UgfbItYBaSiNvl3zmRrS3p/b22XwptCdIf7mA42rGXM=";
>    };
>  
> +  npmDepsHash = "sha256-NSHsw/+dmdc2+yo4/NgT0YMMrCuL8JjRR6MSJ5xQTiE=";
> +
> +  npmBuildScript = "dist";
> +
>    installPhase = ''

Went with the `mv` suggestion. Also purged the dist directory prebuild to make sure we really only get what we build.
