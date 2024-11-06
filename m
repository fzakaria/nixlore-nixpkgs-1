From: "Anillc" <Anillc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gjs-osk: init at unstable-2024-09-24
Date: Wed, 06 Nov 2024 10:49:29 +0000
Message-ID: <353698.rc1830809773@nixpkgs.nixlore.dev>
In-Reply-To: <353698.rc1830670790@nixpkgs.nixlore.dev>
References: <353698@nixpkgs.nixlore.dev> <353698.rc1830670790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353698#discussion_r1830809773
X-GitHub-Login: Anillc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/gjs-osk/default.nix b/pkgs/desktops/gnome/extensions/gjs-osk/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +let
> +  uuid = "gjsosk@vishram1123.com";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "gjs-osk";
> +  version = "unstable-2024-09-24";

It doesn't show the version on its GitHub repo. Should I use the version on https://extensions.gnome.org?

Currently I have used `0`.
