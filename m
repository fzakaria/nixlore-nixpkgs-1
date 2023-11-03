From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rshim-user-space: add bfb-install
Date: Fri, 03 Nov 2023 14:10:03 +0000
Message-ID: <261376.rc1381742725@nixpkgs.nixlore.dev>
In-Reply-To: <261376.patch.271b097d2493@nixpkgs.nixlore.dev>
References: <261376@nixpkgs.nixlore.dev> <261376.patch.271b097d2493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261376#discussion_r1381742725
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rshim-user-space/default.nix b/pkgs/tools/misc/rshim-user-space/default.nix
> @@ -24,12 +27,15 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    buildInputs = [
>      pciutils
>      libusb1
>      fuse
> +    busybox
> +    pv

This shouldn't be needed if you wrap them explicitly.
