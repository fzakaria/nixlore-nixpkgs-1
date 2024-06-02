From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-menu: adopt, 0.4.1 -> 0.4.3
Date: Sun, 02 Jun 2024 17:55:50 +0000
Message-ID: <315811.rc1623624877@nixpkgs.nixlore.dev>
In-Reply-To: <315811.rc1623523419@nixpkgs.nixlore.dev>
References: <315811@nixpkgs.nixlore.dev> <315811.rc1623523419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315811#discussion_r1623624877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bitwarden-menu/default.nix b/pkgs/applications/misc/bitwarden-menu/default.nix
> @@ -1,23 +1,30 @@
> [...]
>  }:
>  
>  buildPythonApplication rec {
>    pname = "bitwarden-menu";
> -  version = "0.4.1";
> -  format = "setuptools";
> +  version = "0.4.3";
> +  format = "pyproject";

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
