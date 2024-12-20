From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: init at 3.19.2.400
Date: Fri, 20 Dec 2024 03:19:21 +0000
Message-ID: <360662.rc1893429346@nixpkgs.nixlore.dev>
In-Reply-To: <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
References: <360662@nixpkgs.nixlore.dev> <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360662#discussion_r1893429346
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,251 @@
> [...]
> +  pkg-config,
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +  wireplumber,
> +  libportal,
> +  xdg-desktop-portal,
> +  opencv,

https://github.com/xuwd1/wemeet-wayland-screenshare/pull/6
Should we use the default OpenCV package instead of a pruned one like [opencv4WithoutCuda](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=opencv)? IMO this is unnecessary since only core/imgproc are included.
