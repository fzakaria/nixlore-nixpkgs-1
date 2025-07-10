From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Thu, 10 Jul 2025 13:01:55 +0000
Message-ID: <412710.rc2197674494@nixpkgs.nixlore.dev>
In-Reply-To: <412710.rc2196282345@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.rc2196282345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2197674494
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  buildNoDefaultFeatures = true;
> +  buildFeatures =
> +    [
> +      "cli"
> +    ]
> +    ++ lib.optional withServer [
> +      "server"
> +    ];

damn, probably made a typo. Thanks for noticing
