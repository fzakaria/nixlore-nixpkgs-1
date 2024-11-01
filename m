From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Fri, 01 Nov 2024 17:24:25 +0000
Message-ID: <350645.rc1826097254@nixpkgs.nixlore.dev>
In-Reply-To: <350645.patch.6d0241ebb0d9@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.patch.6d0241ebb0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1826097254
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pds/package.nix b/pkgs/by-name/pd/pds/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    '';
> +  };
> +in
> +
> +# NOTE: Package comes with `pnpm-lock.yaml` but we cannot use `pnpm.fetchDeps` here because it
> +# does not work with `sharp` NPM dependency that needs `vips` and `pkg-config`
> +# Regenerate `package-lock.json` with `npm i --package-lock-only`
> +buildNpmPackage (rec {

Unused params around rec
