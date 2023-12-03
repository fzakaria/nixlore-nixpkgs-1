From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-10-23 -> unstable-2023-11-27; harec: unstable-2023-10-22 -> unstable-2023-11-29
Date: Sun, 03 Dec 2023 20:28:09 +0000
Message-ID: <271476.rc1413201503@nixpkgs.nixlore.dev>
In-Reply-To: <271476.rc1413178937@nixpkgs.nixlore.dev>
References: <271476@nixpkgs.nixlore.dev> <271476.rc1413178937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271476#discussion_r1413201503
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    "HARECACHE=.cache"
> +    "PREFIX=${builtins.placeholder "out"}"
> +    "PLATFORM=${platform}"
> +    "ARCH=${arch}"
> +  ];
> +
> +  # Append the distribution name to the version
> +  env.LOCALVER = "nix";

Changed `LOCALVER` from `nix` to `nixpkgs`.
