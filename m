From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Tue, 21 Jan 2025 08:54:31 +0000
Message-ID: <375328.rc1923309338@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1923299795@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1923299795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1923309338
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    url = "https://codeberg.org/xrsh/xrsh.git";
> +    rev = "12f84e4cf72bf1e1268a6a4120594a825a8f66a7";
> +    sha256 = "sha256-0MBBlqL2TWgN94ErI2Joub0Aub5XBxGWXILPDAfiNpc=";
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''

there are no runHooks needed for this pkg
