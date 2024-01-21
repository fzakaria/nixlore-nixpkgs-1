From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Sun, 21 Jan 2024 04:45:20 +0000
Message-ID: <281858.rc1460717117@nixpkgs.nixlore.dev>
In-Reply-To: <281858.r1834924668@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.r1834924668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1460717117
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/40.nix b/pkgs/development/python-modules/cryptography/40.nix
> @@ -0,0 +1,112 @@
> [...]
> +}:
> +
> +let
> +  cryptography-vectors = callPackage ./40_vectors.nix { };
> +in
> +buildPythonPackage rec {
> +  pname = "cryptography";
> +  version = "40.0.1"; # Also update the hash in vectors.nix

Why not 40.0.2?
