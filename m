From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gnucash: Build from existing gnucash package
Date: Mon, 07 Apr 2025 16:20:33 +0000
Message-ID: <387100.rc2031593744@nixpkgs.nixlore.dev>
In-Reply-To: <387100.patch.f32ae9bf8c94@nixpkgs.nixlore.dev>
References: <387100@nixpkgs.nixlore.dev> <387100.patch.f32ae9bf8c94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387100#discussion_r2031593744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
> @@ -94,6 +103,20 @@ stdenv.mkDerivation rec {
>      })
>    ];
> 
> +  postPatch = ''
> +    patch -p0 <<END_PATCH

Please commit the patch as a file to make working with it easier
