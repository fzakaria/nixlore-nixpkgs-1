From: "Sh0g0-1758" <Sh0g0-1758@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alive2: init at 0-unstable-2024-09-23
Date: Mon, 23 Sep 2024 14:11:47 +0000
Message-ID: <341643.rc1771523875@nixpkgs.nixlore.dev>
In-Reply-To: <341643.rc1766701316@nixpkgs.nixlore.dev>
References: <341643@nixpkgs.nixlore.dev> <341643.rc1766701316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341643#discussion_r1771523875
X-GitHub-Login: Sh0g0-1758
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -0,0 +1,48 @@
> +{ lib, stdenv, fetchFromGitHub, re2c, z3, hiredis, llvm_18, cmake, ninja, git }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "alive2";
> +  version = "84041960f183aec74d740ff881c95a4ce5234d3d";

updated commit message. I hope that's what you meant by this.
