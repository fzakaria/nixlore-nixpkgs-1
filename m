From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.hourly-weather: init at 6.1.0
Date: Fri, 30 Aug 2024 12:00:03 +0000
Message-ID: <338391.rc1738501458@nixpkgs.nixlore.dev>
In-Reply-To: <338391.patch.f541b6839489@nixpkgs.nixlore.dev>
References: <338391@nixpkgs.nixlore.dev> <338391.patch.f541b6839489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338391#discussion_r1738501458
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "lovelace-hourly-weather";
> +    rev = version;
> +    hash = "sha256-IvwWeksEnq44PhCpUXVufYb8w5XEX9Dk0LMLLeM7Dps=";
> +  };
> +
> +  npmDepsHash = "sha256-4uQfaYMg533xZobAl6+/9+FsHAFBm03wrF01nDa53Qg=";
> +
> +  env.CYPRESS_INSTALL_BINARY = "0";

I am not 100% sure about this, I picked it out of another derivation using `buildNpmPackage` and it helped the failing build...
