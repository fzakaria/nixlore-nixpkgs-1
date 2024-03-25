From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Mon, 25 Mar 2024 15:15:28 +0000
Message-ID: <290122.rc1537767390@nixpkgs.nixlore.dev>
In-Reply-To: <290122.patch.f0887fa04002@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.patch.f0887fa04002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1537767390
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
> @@ -17,137 +20,94 @@ let
>      { name = "libXfixes.so"; pkg = xorg.libXfixes; }
>      { name = "libXrandr.so"; pkg = xorg.libXrandr; }
>    ];
> +in stdenv.mkDerivation (finalAttrs: {

nit: Do you refer to `finalAttrs` anywhere or is this a left-over?
