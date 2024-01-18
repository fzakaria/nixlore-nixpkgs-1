From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.119.3 -> 3.122.5, use appimage
Date: Thu, 18 Jan 2024 09:32:37 +0000
Message-ID: <278953.rc1457168564@nixpkgs.nixlore.dev>
In-Reply-To: <278953.patch.14aefb6fbd9f@nixpkgs.nixlore.dev>
References: <278953@nixpkgs.nixlore.dev> <278953.patch.14aefb6fbd9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278953#discussion_r1457168564
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,61 +1,37 @@
> [...]
> +, fetchurl
> +}:
>  
> -stdenv.mkDerivation rec {
> +appimageTools.wrapType2 rec {
>    pname = "tutanota-desktop";
> -  version = "3.119.3";
> +  version = "3.119.10";

The most recent version is 3.120.6 by now btw.
