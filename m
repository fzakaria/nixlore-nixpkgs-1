From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.{jax,jaxlib}: 0.4.28 -> 0.4.38; use jaxlib-bin by default
Date: Sun, 29 Dec 2024 11:35:42 +0000
Message-ID: <363130.rc1899113936@nixpkgs.nixlore.dev>
In-Reply-To: <363130.rc1874838904@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev> <363130.rc1874838904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130#discussion_r1899113936
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -168,10 +174,10 @@ buildPythonPackage {
>  
>    disabled =

I'm not aggressively trying to remove it, but it seems a bit redundant here.
