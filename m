From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djlint: 1.32.1 -> 1.34.1
Date: Thu, 28 Dec 2023 13:48:30 +0000
Message-ID: <277309.rc1437679250@nixpkgs.nixlore.dev>
In-Reply-To: <277309.patch.823c595d1cd6@nixpkgs.nixlore.dev>
References: <277309@nixpkgs.nixlore.dev> <277309.patch.823c595d1cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277309#discussion_r1437679250
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/djlint/default.nix b/pkgs/development/tools/djlint/default.nix
> @@ -5,14 +5,14 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "djlint";
> -  version = "1.32.1";
> +  version = "1.34.1";
>    format = "pyproject";

Please consider to use `pyproject = true` instead of `format = "pyproject"`.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
