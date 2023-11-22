From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: look for files in `targetOffset`
Date: Wed, 22 Nov 2023 12:07:09 +0000
Message-ID: <267550.rc1401948995@nixpkgs.nixlore.dev>
In-Reply-To: <267550.patch.18951ce70317@nixpkgs.nixlore.dev>
References: <267550@nixpkgs.nixlore.dev> <267550.patch.18951ce70317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267550#discussion_r1401948995
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
> @@ -45,9 +45,6 @@ stdenv.mkDerivation rec {
>      desktop-file-utils
>      libxml2
>      gobject-introspection # for finding vapi files

presumably this gobject-introspection can be removed while you're here too, going by the comment.
