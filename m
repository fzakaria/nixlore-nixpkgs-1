From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: set min version to 13 on darwin
Date: Fri, 27 Dec 2024 13:11:42 +0000
Message-ID: <368538.rc1898503904@nixpkgs.nixlore.dev>
In-Reply-To: <368538.patch.84145f7bda3c@nixpkgs.nixlore.dev>
References: <368538@nixpkgs.nixlore.dev> <368538.patch.84145f7bda3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368538#discussion_r1898503904
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -72,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-+FnwvGXh9TPQQLvoySvP7O5a8skhpmh8ZS+0TQib2JQ=";
>    };
>  
> -  depsBuildBuild = [ buildPackages.stdenv.cc ]
> +  depsBuildBuild = [ buildPackages.stdenv.cc darwinSDK ]

hmm, maybe I shouldn't be nesting arrays here and below.
