From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatprints: init at 1.1.4
Date: Sun, 19 Jan 2025 11:44:30 +0000
Message-ID: <373546.rc1921534849@nixpkgs.nixlore.dev>
In-Reply-To: <373546.rc1921534413@nixpkgs.nixlore.dev>
References: <373546@nixpkgs.nixlore.dev> <373546.rc1921534413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373546#discussion_r1921534849
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beatprints/default.nix b/pkgs/development/python-modules/beatprints/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    requests
> +    pylette
> +    lrclibapi
> +    fonttools
> +    questionary
> +    rich
> +    toml
> +    pillow_10_4_0

It is indeed required by the dependencies listed in the project for the [current release](https://github.com/TrueMyst/BeatPrints/blob/v1.1.3/pyproject.toml#L18). How does this conflict with the python path ? I managed to build it successfully with both `nix-build -A python3Packages.beatprints` and `nixpkgs-review`. It works like intended.
