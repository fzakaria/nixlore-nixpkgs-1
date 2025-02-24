From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cproxy: init at 4.2.2
Date: Mon, 24 Feb 2025 14:49:08 +0000
Message-ID: <384784.rc1967797608@nixpkgs.nixlore.dev>
In-Reply-To: <384784.patch.5dff09858ab1@nixpkgs.nixlore.dev>
References: <384784@nixpkgs.nixlore.dev> <384784.patch.5dff09858ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384784#discussion_r1967797608
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cproxy/package.nix b/pkgs/by-name/cp/cproxy/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "cproxy";
> +    rev = "v${version}";
> +    hash = "sha256-WU2goAiTPE8cTK3dDSX+RHvVBoY5QMBTZc1bu8ZOQn8=";
> +  };
> +
> +  cargoHash = "sha256-MTBaraHZ60QhgaQn95pmFb23nC6D+KLWAmS186qyaFg=";
> +  useFetchCargoVendor = true;
> +

add nix-update-script
