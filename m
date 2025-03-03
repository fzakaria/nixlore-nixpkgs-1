From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackvoxel: init at 2.5
Date: Mon, 03 Mar 2025 15:26:37 +0000
Message-ID: <386453.rc1977717019@nixpkgs.nixlore.dev>
In-Reply-To: <386453.rc1976755936@nixpkgs.nixlore.dev>
References: <386453@nixpkgs.nixlore.dev> <386453.rc1976755936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386453#discussion_r1977717019
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Blackvoxel";
> +    repo = "Blackvoxel";
> +    tag = finalAttrs.version;
> +    hash = "sha256-Uj3TfxAsLddsPiWDcLKjpduqvgVjnESZM4YPHT90YYY=";
> +  };
> +
> +  patches = [ ./remove-m64.patch ];

Done
