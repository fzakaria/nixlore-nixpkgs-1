From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e1s: init at 1.0.34
Date: Fri, 10 May 2024 16:03:15 +0000
Message-ID: <310602.rc1596937091@nixpkgs.nixlore.dev>
In-Reply-To: <310602.rc1596856877@nixpkgs.nixlore.dev>
References: <310602@nixpkgs.nixlore.dev> <310602.rc1596856877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310602#discussion_r1596937091
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e1/e1s/package.nix b/pkgs/by-name/e1/e1s/package.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, buildGoModule, fetchFromGitHub }:

This isn't enforced as of yet, and once it's enforced would be done so by CI. Until then we don't need to nit about it.

But yes, eventually we will switch to using `nixfmt-rfc-style` treewide.
