From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remove cov-core, nose-cov and fix their dependencies
Date: Sun, 10 Dec 2023 16:37:11 +0000
Message-ID: <267495.rc1421780621@nixpkgs.nixlore.dev>
In-Reply-To: <267495.patch.3b962763f499@nixpkgs.nixlore.dev>
References: <267495@nixpkgs.nixlore.dev> <267495.patch.3b962763f499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267495#discussion_r1421780621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylti/default.nix b/pkgs/development/python-modules/pylti/default.nix
> @@ -12,7 +12,6 @@
>  , pytest

This package is 2.7 only and has no reverse deps. We could also remove it.
