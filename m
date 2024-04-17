From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkeybd: add HTTPS source URL
Date: Wed, 17 Apr 2024 16:10:21 +0000
Message-ID: <281697.rc1569105208@nixpkgs.nixlore.dev>
In-Reply-To: <281697.patch.1c76a0d0f3e3@nixpkgs.nixlore.dev>
References: <281697@nixpkgs.nixlore.dev> <281697.patch.1c76a0d0f3e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281697#discussion_r1569105208
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vkeybd/default.nix b/pkgs/applications/audio/vkeybd/default.nix
> @@ -5,7 +5,10 @@ stdenv.mkDerivation  rec {
>    version = "0.1.18d";
>  
>    src = fetchurl {
> -    url = "ftp://ftp.suse.com/pub/people/tiwai/vkeybd/${pname}-${version}.tar.bz2";
> +    urls = [
> +      "ftp://ftp.suse.com/pub/people/tiwai/vkeybd/${pname}-${version}.tar.bz2"
> +      "https://mirrors.lug.mtu.edu/gentoo/distfiles/e6/${pname}-${version}.tar.bz2"

is the /e6/ directory considered stable?
