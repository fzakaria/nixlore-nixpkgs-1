From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: refactor
Date: Sun, 06 Apr 2025 22:12:45 +0000
Message-ID: <392398.rc2030285704@nixpkgs.nixlore.dev>
In-Reply-To: <392398.rc2030261595@nixpkgs.nixlore.dev>
References: <392398@nixpkgs.nixlore.dev> <392398.rc2030261595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392398#discussion_r2030285704
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -143,42 +141,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      (cmakeBool "USE_SYSTEM_LIBS" true)
> -      (cmakeBool "DISABLE_SYSTEM_DYNARMIC" true)
> -      (cmakeBool "DISABLE_SYSTEM_GLSLANG" true)
> -      (cmakeBool "DISABLE_SYSTEM_LODEPNG" true)
> -      (cmakeBool "DISABLE_SYSTEM_VMA" true)
> -      (cmakeBool "DISABLE_SYSTEM_XBYAK" true)
> -      (cmakeBool "ENABLE_QT" enableQt)
> -      (cmakeBool "ENABLE_SDL2_FRONTEND" enableSdl2Frontend)

I opened https://github.com/NixOS/nixpkgs/pull/396667.
