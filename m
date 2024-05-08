From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Wed, 08 May 2024 17:52:58 +0000
Message-ID: <295107.rc1594422085@nixpkgs.nixlore.dev>
In-Reply-To: <295107.rc1594274975@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.rc1594274975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1594422085
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  pkg-config,
> +  autoPatchelfHook,
> +  extra-cmake-modules,
> +  nix-update-script
> +}:
> +stdenv.mkDerivation (finalAttrs: {

`finalAttrs.version` is used in for `src.rev`
