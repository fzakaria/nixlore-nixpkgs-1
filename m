From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shen-sbcl: 3.0.3 -> 39.1
Date: Tue, 11 Mar 2025 01:49:26 +0000
Message-ID: <380807.rc1988240233@nixpkgs.nixlore.dev>
In-Reply-To: <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
References: <380807@nixpkgs.nixlore.dev> <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380807#discussion_r1988240233
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
> @@ -1,43 +1,40 @@
> [...]
> +  version = "39.1";
> +  nativeBuildInputs = [ sbcl ];
> +  src = fetchzip {
> +    url = "https://www.shenlanguage.org/Download/S${finalAttrs.version}.zip";
> +    hash = "sha256-reN9avgYGYCMiA5BeHLhRK51liKF2ctqIgxf+4IWjVY=";
>    };
> +  dontStrip = true; # necessary to prevent runtime errors with sbcl
> +  buildPhase = ''

Nit: Multi-line attributes are usually separated by empty lines
