From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackvoxel: init at 2.5
Date: Sun, 02 Mar 2025 15:39:44 +0000
Message-ID: <380717.rc1976656269@nixpkgs.nixlore.dev>
In-Reply-To: <380717.rc1976608444@nixpkgs.nixlore.dev>
References: <380717@nixpkgs.nixlore.dev> <380717.rc1976608444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380717#discussion_r1976656269
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    owner = "Blackvoxel";
> +    repo = "Blackvoxel";
> +    tag = finalAttrs.version;
> +    hash = "sha256-Uj3TfxAsLddsPiWDcLKjpduqvgVjnESZM4YPHT90YYY=";
> +  };
> +
> +  buildFlags = [ "BV_DATA_LOCATION_DIR=$(out)/data" ];
> +

Good to know.
