From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: init at 7.3.1
Date: Wed, 03 Jan 2024 21:36:49 +0000
Message-ID: <277966.rc1440980920@nixpkgs.nixlore.dev>
In-Reply-To: <277966.rc1439041044@nixpkgs.nixlore.dev>
References: <277966@nixpkgs.nixlore.dev> <277966.rc1439041044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277966#discussion_r1440980920
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [ perl538Packages.LocaleGettext ];
> +
> +  makeFlags = [
> +    "PREFIX=$out"
> +  ];
> +
> +  configurePlatforms = [ "build" ];

Sorry for my mistakes. Thank you for the suggestions.
