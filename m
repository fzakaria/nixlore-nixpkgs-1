From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxwitness-client: init at 6.0.3.40736
Date: Wed, 02 Jul 2025 12:23:31 +0000
Message-ID: <421568.rc2179917392@nixpkgs.nixlore.dev>
In-Reply-To: <421568.patch.c7526f423c8b@nixpkgs.nixlore.dev>
References: <421568@nixpkgs.nixlore.dev> <421568.patch.c7526f423c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421568#discussion_r2179917392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nx/nxwitness-client/package.nix b/pkgs/by-name/nx/nxwitness-client/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    '';
> +  });
> +in
> +# only runs in an FHS env for some reason
> +buildFHSEnv {
> +  inherit (nxwitness_client) pname version meta;
> +  targetPkgs = (
> +    pkgs:

Not sure how to use the argument here properly.
