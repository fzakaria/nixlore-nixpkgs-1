From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `nixfmt-classic` from `updateScript`
Date: Wed, 15 Jan 2025 06:37:52 +0000
Message-ID: <373942.rc1916012895@nixpkgs.nixlore.dev>
In-Reply-To: <373942.patch.a2d044c46a9d@nixpkgs.nixlore.dev>
References: <373942@nixpkgs.nixlore.dev> <373942.patch.a2d044c46a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373942#discussion_r1916012895
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/2.x.nix b/pkgs/development/compilers/scala/2.x.nix
> @@ -108,7 +106,6 @@ stdenv.mkDerivation rec {
>          nixpkgs="$(git rev-parse --show-toplevel)"
>          default_nix="$nixpkgs/pkgs/development/compilers/scala/2.x.nix"

Ditto.
