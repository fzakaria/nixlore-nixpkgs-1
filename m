From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytermusic: init at 0.1.0
Date: Fri, 26 Apr 2024 08:58:47 +0000
Message-ID: <306630.rc1580714067@nixpkgs.nixlore.dev>
In-Reply-To: <306630.patch.64cfcd5f228d@nixpkgs.nixlore.dev>
References: <306630@nixpkgs.nixlore.dev> <306630.patch.64cfcd5f228d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306630#discussion_r1580714067
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytermusic/package.nix b/pkgs/by-name/yt/ytermusic/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  openssl,
> +  alsa-lib,
> +  dbus,
> +  fetchFromGitHub,
> +}: let
> +  inherit (lib) optionalString;
> +in
> +  stdenv.mkDerivation (finalAttrs: {

Please use `rustPlatform.buildRustPackage`.
