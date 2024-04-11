From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc1541: init at 4.1
Date: Thu, 11 Apr 2024 14:17:44 +0000
Message-ID: <291473.rc1561104673@nixpkgs.nixlore.dev>
In-Reply-To: <291473.rc1560466765@nixpkgs.nixlore.dev>
References: <291473@nixpkgs.nixlore.dev> <291473.rc1560466765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291473#discussion_r1561104673
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc1541/package.nix b/pkgs/by-name/cc/cc1541/package.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, stdenv
> +, fetchFromBitbucket
> +, asciidoc
> +}:
> +
> +stdenv.mkDerivation rec {

Resolved anyway
