From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add gruvbox-material-gtk
Date: Sun, 04 Feb 2024 00:38:48 +0000
Message-ID: <285244.rc1477145238@nixpkgs.nixlore.dev>
In-Reply-To: <285244.patch.73f8fbd8e8ab@nixpkgs.nixlore.dev>
References: <285244@nixpkgs.nixlore.dev> <285244.patch.73f8fbd8e8ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285244#discussion_r1477145238
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/gruvbox-material-gtk/default.nix b/pkgs/data/themes/gruvbox-material-gtk/default.nix
> @@ -0,0 +1,30 @@
> +{lib, stdenv, fetchFromGitHub, gtk-engine-murrine }: 
> +
> +stdenv.mkDerivation rec {
> +  name = "gruvbox-material-gtk";

where is the version?
