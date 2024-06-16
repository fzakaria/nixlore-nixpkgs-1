From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Sun, 16 Jun 2024 12:04:58 +0000
Message-ID: <320060.rc1641814445@nixpkgs.nixlore.dev>
In-Reply-To: <320060.rc1641175842@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.rc1641175842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1641814445
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +      runHook postBuild
> +    '';
> +    env.NUXT_TELEMETRY_DISABLED = 1;
> +
> +    nativeBuildInputs = [
> +      nodePackages.pnpm
> +      #breakpointHook

yeap. Seems I forgot to remove it.
