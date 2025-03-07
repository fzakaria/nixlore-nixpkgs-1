From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] hydrus: 609 -> 612, move to by-name, fix on darwin
Date: Fri, 07 Mar 2025 13:39:05 +0000
Message-ID: <387547.rc1985078907@nixpkgs.nixlore.dev>
In-Reply-To: <387547.patch.cb9fc3024535@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev> <387547.patch.cb9fc3024535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547#discussion_r1985078907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix
> @@ -50,7 +52,7 @@ python3Packages.buildPythonApplication rec {
>      })
>    ];
>  
> -  propagatedBuildInputs = with python3Packages; [
> +  dependencies = with python3Packages; [

The change to dependencies seems to be also in the wrong commit
