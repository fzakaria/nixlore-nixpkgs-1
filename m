From: "LilleAila" <LilleAila@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Sat, 06 Jul 2024 17:27:01 +0000
Message-ID: <324894.rc1667396979@nixpkgs.nixlore.dev>
In-Reply-To: <324894.patch.ebbc04096888@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.patch.ebbc04096888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1667396979
X-GitHub-Login: LilleAila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +      # For `undetected_chromedriver`
> +      requests
> +      websockets
> +    ]
> +  );
> +in
> +stdenv.mkDerivation (finalAttrs: {

Use `rec` instead of `(finalAttrs: `?
