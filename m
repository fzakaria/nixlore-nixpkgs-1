From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Mon, 07 Apr 2025 15:53:19 +0000
Message-ID: <396769.rc2031548474@nixpkgs.nixlore.dev>
In-Reply-To: <396769.rc2031520928@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev> <396769.rc2031520928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#discussion_r2031548474
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  stdenv,
> +  darwin,
> +  alsa-lib,
> +  udev,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "bevy_skein";
> +  version = "0.2.0-rc.1";

This is in the toml file. https://github.com/rust-adventure/skein/blob/main/Cargo.toml
