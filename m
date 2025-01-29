From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.miss-hit: init at 0.9.44
Date: Wed, 29 Jan 2025 14:12:52 +0000
Message-ID: <376902.rc1933956463@nixpkgs.nixlore.dev>
In-Reply-To: <376902.patch.c1dc9af8778d@nixpkgs.nixlore.dev>
References: <376902@nixpkgs.nixlore.dev> <376902.patch.c1dc9af8778d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376902#discussion_r1933956463
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miss-hit-core/default.nix b/pkgs/development/python-modules/miss-hit-core/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  configurePhase = ''
> +    cp setup_gpl.py setup.py
> +    mkdir -p miss_hit_core/resources/assets
> +    cp docs/style.css miss_hit_core/resources
> +    cp docs/assets/* miss_hit_core/resources/assets
> +  '';

runHook {pre,post}Configure?
