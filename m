From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Sun, 04 Feb 2024 21:21:21 +0000
Message-ID: <277531.rc1477442980@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477346449@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477346449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1477442980
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "xdg-desktop-portal-termfilechooser";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "nani8ot";

@jtojnar The forks look dead too, which is probably fine, if development is "done". Just wondering why this fork specifically, and IMO the homepage should match.
