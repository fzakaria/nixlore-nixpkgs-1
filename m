From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-connections: 47.0 -> 47.2.1
Date: Mon, 03 Feb 2025 13:34:54 +0000
Message-ID: <378704.rc1939387631@nixpkgs.nixlore.dev>
In-Reply-To: <378704.patch.0589687252a9@nixpkgs.nixlore.dev>
References: <378704@nixpkgs.nixlore.dev> <378704.patch.0589687252a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378704#discussion_r1939387631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-connections/package.nix b/pkgs/by-name/gn/gnome-connections/package.nix
> @@ -20,13 +20,16 @@
>    gnome,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "gnome-connections";
> -  version = "47.0";
> +  version = "47.2.1";

Release is already on the download server: https://download.gnome.org/sources/gnome-connections/47/
