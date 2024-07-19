From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: 4.8.4 -> 4.8.11
Date: Fri, 19 Jul 2024 09:15:54 +0000
Message-ID: <298393.rc1684096696@nixpkgs.nixlore.dev>
In-Reply-To: <298393.patch.4c946aea09f0@nixpkgs.nixlore.dev>
References: <298393@nixpkgs.nixlore.dev> <298393.patch.4c946aea09f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298393#discussion_r1684096696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
> @@ -21,24 +22,27 @@
>  
>  buildPythonPackage rec {
>    pname = "sourmash";
> -  version = "4.8.4";
> +  version = "4.8.10";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
