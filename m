From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtv-dl: init at 0.23.25
Date: Thu, 05 Sep 2024 12:43:16 +0000
Message-ID: <270215.rc1745442299@nixpkgs.nixlore.dev>
In-Reply-To: <270215.rc1740630009@nixpkgs.nixlore.dev>
References: <270215@nixpkgs.nixlore.dev> <270215.rc1740630009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270215#discussion_r1745442299
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mtv-dl/default.nix b/pkgs/tools/misc/mtv-dl/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, python3, fetchPypi }:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "mtv-dl";
> +  version = "0.23.12";
> +  format = "pyproject";

Updated
