From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] febio: 3.6 -> 4.7; febio-studio: 1.6.1 -> 2.7
Date: Sat, 03 Aug 2024 16:50:21 +0000
Message-ID: <331864.rc1702842751@nixpkgs.nixlore.dev>
In-Reply-To: <331864.patch.aa4aae33c517@nixpkgs.nixlore.dev>
References: <331864@nixpkgs.nixlore.dev> <331864.patch.aa4aae33c517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331864#discussion_r1702842751
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/febio-studio/package.nix b/pkgs/by-name/fe/febio-studio/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  overrideSDK,
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +  zlib,
> +  libGLU,
> +  qt6Packages,
> +  febio,

Confirmed that this derivation builds with `febio = febio.override { mklSupport = false; }`
