From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pylint: 2.17.5 -> 3.0.1, python311Packages.astroid: 2.15.6 -> 3.0.1, nbqa: 1.7.0 -> 1.7.1
Date: Sat, 02 Dec 2023 01:16:06 +0000
Message-ID: <269847.rc1412693146@nixpkgs.nixlore.dev>
In-Reply-To: <269847.patch.b03c91ea0566@nixpkgs.nixlore.dev>
References: <269847@nixpkgs.nixlore.dev> <269847.patch.b03c91ea0566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269847#discussion_r1412693146
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -7,13 +7,13 @@
>  }:
>  python3.pkgs.buildPythonApplication rec {
>    pname = "nbqa";
> -  version = "1.7.0";
> +  version = "1.7.1";

Enable the PEP517 builder.
