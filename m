From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnotify: 0.8.3 -> 0.8.4
Date: Sat, 01 Mar 2025 22:35:11 +0000
Message-ID: <384286.rc1976502011@nixpkgs.nixlore.dev>
In-Reply-To: <384286.patch.d66c1888bb00@nixpkgs.nixlore.dev>
References: <384286@nixpkgs.nixlore.dev> <384286.patch.d66c1888bb00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384286#discussion_r1976502011
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnotify/package.nix b/pkgs/by-name/li/libnotify/package.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
>        ninja
>        pkg-config
>        libxslt
> -      docbook-xsl-ns
> +      docbook_xsl

This is an alias, the canonical name is `docbook-xsl-nons`. But it is really [incorrect and breaks the man page](https://gitlab.gnome.org/GNOME/libnotify/-/merge_requests/37#note_2366448).
