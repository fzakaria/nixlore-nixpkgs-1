From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Thu, 09 May 2024 01:21:58 +0000
Message-ID: <295107.rc1594857502@nixpkgs.nixlore.dev>
In-Reply-To: <295107.rc1594288848@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.rc1594288848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1594857502
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  cmake,
> +  pkg-config,
> +  autoPatchelfHook,
> +  extra-cmake-modules,
> +  nix-update-script
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "basalt";

Yeah, makes sense, fixed now.
