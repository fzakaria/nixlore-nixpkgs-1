From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Thu, 09 May 2024 15:26:16 +0000
Message-ID: <295107.rc1595604530@nixpkgs.nixlore.dev>
In-Reply-To: <295107.rc1594274975@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.rc1594274975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1595604530
X-GitHub-Login: Pandapip1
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

Got it. This can be marked as resolved.
