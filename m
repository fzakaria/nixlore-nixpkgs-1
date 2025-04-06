From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] firewalld: repackage
Date: Sun, 06 Apr 2025 11:11:33 +0000
Message-ID: <389437.rc2030118571@nixpkgs.nixlore.dev>
In-Reply-To: <389437.rc2030117247@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev> <389437.rc2030117247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437#discussion_r2030118571
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
> @@ -48,69 +54,102 @@ stdenv.mkDerivation rec {
> [...]
> +      automake
>        docbook_xml_dtd_42
>        docbook-xsl-nons
>        glib
>        intltool
> +      ipset
> +      iptables
> +      kmod

Yes, build logs can be found here: https://logs.ofborg.org/?key=nixos/nixpkgs.389437&attempt_id=90e95140-67d8-4bfd-93cc-cc64cea4b3d7.

I'm not really sure what impact at runtime it will have if they are not found at build time though.
