From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: init at 0-unstable-2024-01-17
Date: Sun, 14 Jan 2024 14:47:32 +0000
Message-ID: <266339.rc1451746991@nixpkgs.nixlore.dev>
In-Reply-To: <266339.patch.7d758e356c08@nixpkgs.nixlore.dev>
References: <266339@nixpkgs.nixlore.dev> <266339.patch.7d758e356c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266339#discussion_r1451746991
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

`version = "0-unstable-2023-01-12"` since the latest commit is on January 12th instead of 14th, PR title and commit msg needs to reflect that as well.
