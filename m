From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xdot: 1.3 -> 1.4
Date: Tue, 23 Jul 2024 17:34:24 +0000
Message-ID: <329455.rc1688455045@nixpkgs.nixlore.dev>
In-Reply-To: <329455.patch.a19c1f8a60ee@nixpkgs.nixlore.dev>
References: <329455@nixpkgs.nixlore.dev> <329455.patch.a19c1f8a60ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329455#discussion_r1688455045
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
> @@ -33,6 +34,7 @@ buildPythonPackage rec {
>      graphviz
>      gtk3

These two shouldn't be propagated.
