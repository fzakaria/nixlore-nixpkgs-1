From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.inquirer: 3.2.5 -> 3.3.0
Date: Fri, 09 Aug 2024 14:07:46 +0000
Message-ID: <327632.rc1711539545@nixpkgs.nixlore.dev>
In-Reply-To: <327632.rc1711483758@nixpkgs.nixlore.dev>
References: <327632@nixpkgs.nixlore.dev> <327632.rc1711483758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327632#discussion_r1711539545
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inquirer/default.nix b/pkgs/development/python-modules/inquirer/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "inquirer";
> -  version = "3.2.5";
> +  version = "3.3.0";
>    format = "pyproject";

We should probably avoid these changes to r-ryantm's PR since someone else will have to take ownership of the PR.
