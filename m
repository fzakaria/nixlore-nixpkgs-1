From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Mon, 07 Apr 2025 20:33:54 +0000
Message-ID: <396769.rc2031968997@nixpkgs.nixlore.dev>
In-Reply-To: <396769.rc2031958551@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev> <396769.rc2031958551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#discussion_r2031968997
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pkg-config,
> +  openssl,
> +  stdenv,
> +  darwin,
> +  alsa-lib,
> +  udev,
> +}:
> +rustPlatform.buildRustPackage rec {

I'll try it.
