From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Wed, 07 Feb 2024 20:08:24 +0000
Message-ID: <277531.rc1482022888@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477345613@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477345613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1482022888
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +, scdoc
> +, systemd
> +, wayland
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "xdg-desktop-portal-termfilechooser";
> +  version = "0.1.1";

You are completely correct, this is (like some of other review things) something I mistakenly copied from @nani8ot, who wrote the base for this module and package
