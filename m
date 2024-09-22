From: "lgbishop" <lgbishop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-gammarelay-applet: init at 0.1.4
Date: Sun, 22 Sep 2024 12:30:12 +0000
Message-ID: <343679.rc1770543982@nixpkgs.nixlore.dev>
In-Reply-To: <343679.rc1770315791@nixpkgs.nixlore.dev>
References: <343679@nixpkgs.nixlore.dev> <343679.rc1770315791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343679#discussion_r1770543982
X-GitHub-Login: lgbishop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-applet/package.nix b/pkgs/by-name/wl/wl-gammarelay-applet/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  stdenv,
> +  wayland,
> +  libxkbcommon,
> +  fontconfig,
> +  pkg-config,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Fixed: [https://github.com/lgbishop/nixpkgs/commit/7a04a5f084bf94aaefad20daaa32020fde3b0b36](url)
