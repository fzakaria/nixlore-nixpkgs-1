From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphhopper: init at 10.2
Date: Wed, 07 May 2025 09:16:53 +0000
Message-ID: <394116.rc2077198152@nixpkgs.nixlore.dev>
In-Reply-To: <394116.rc2074884641@nixpkgs.nixlore.dev>
References: <394116@nixpkgs.nixlore.dev> <394116.rc2074884641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116#discussion_r2077198152
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphhopper/package.nix b/pkgs/by-name/gr/graphhopper/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +    description = "Fast and memory-efficient routing engine for OpenStreetMap";
> +    homepage = "https://www.graphhopper.com/";
> +    changelog = "https://github.com/graphhopper/graphhopper/releases/tag/${version.patch}";
> +    license = lib.licenses.asl20;
> +    maintainers = [
> +      lib.maintainers.baileylu
> +      lib.teams.geospatial
> +    ];

Thanks for catching that, just fixed 👍
