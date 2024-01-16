From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: init at 0-unstable-2024-01-17
Date: Tue, 16 Jan 2024 15:22:27 +0000
Message-ID: <266339.rc1453584202@nixpkgs.nixlore.dev>
In-Reply-To: <266339.rc1451746991@nixpkgs.nixlore.dev>
References: <266339@nixpkgs.nixlore.dev> <266339.rc1451746991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266339#discussion_r1453584202
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  dbus,
> +  rust,
> +  stdenv,
> +  xdg-desktop-portal-cosmic,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "cosmic-session";
> +  version = "0-unstable-2023-01-14";

> I would also assume `2024-01-12` instead of `2023` for the given commit.

yep
