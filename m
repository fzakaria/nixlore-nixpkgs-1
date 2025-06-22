From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 22 Jun 2025 18:20:22 +0000
Message-ID: <418925.rc2160423085@nixpkgs.nixlore.dev>
In-Reply-To: <418925.rc2160420193@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.rc2160420193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2160423085
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "sha256-QfwZXkUT4U2Gfbv3rk0F/bze9hwJGn7H8t0X1SWqIuc=";
> +  };
> +
> +  build-system = [ cython ];
> +
> +  buildInputs = [ liblo ];
> +
> +  passthru.updateScript = nix-update-script { };

I added this because the previous reviewer requested I add an update script. Is there a nixpkgs standard for whether there should/shouldn't be an update script?
