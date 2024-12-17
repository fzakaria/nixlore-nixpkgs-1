From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.18.1
Date: Tue, 17 Dec 2024 21:57:21 +0000
Message-ID: <366007.rc1889280169@nixpkgs.nixlore.dev>
In-Reply-To: <366007.patch.1b9ee04dbaf7@nixpkgs.nixlore.dev>
References: <366007@nixpkgs.nixlore.dev> <366007.patch.1b9ee04dbaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366007#discussion_r1889280169
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  name = "foxglove-studio";
> +  version = "2.18.1";
> +
> +  src = fetchurl {
> +    url = "https://get.foxglove.dev/desktop/latest/foxglove-studio-latest-linux-amd64.deb?_gl=1*14ju825*_gcl_au*NzYzMDc1MzM1LjE3MzM4NTg1ODk.";
> +    sha256 = "sha256-vHloPOmrr8HR9Su5s84xohh8uCpbG4D9eEqbp+jPsDc=";
> +  };
> +  sourceRoot = ".";

This shouldn't be needed
