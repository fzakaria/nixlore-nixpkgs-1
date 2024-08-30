From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-lovelace-modules.weather-chart-card: init at 2.4.9
Date: Fri, 30 Aug 2024 15:21:32 +0000
Message-ID: <338388.rc1738920364@nixpkgs.nixlore.dev>
In-Reply-To: <338388.patch.3aaf2fd56786@nixpkgs.nixlore.dev>
References: <338388@nixpkgs.nixlore.dev> <338388.patch.3aaf2fd56786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338388#discussion_r1738920364
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mlamberts78";
> +    repo = "weather-chart-card";
> +    rev = "V${version}";
> +    hash = "sha256-1mM5zxBwYUqdoXQyyCJgaih+RlPL+VBWNNbFnErGSco=";
> +  };
> +
> +  npmDepsHash = lib.fakeHash;

^
