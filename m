From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geomet: 1.0.0 -> 1.1.0
Date: Sat, 18 Nov 2023 23:27:02 +0000
Message-ID: <268290.rc1398286522@nixpkgs.nixlore.dev>
In-Reply-To: <268290.patch.3b032f6dd4fa@nixpkgs.nixlore.dev>
References: <268290@nixpkgs.nixlore.dev> <268290.patch.3b032f6dd4fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268290#discussion_r1398286522
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geomet/default.nix b/pkgs/development/python-modules/geomet/default.nix
> @@ -8,7 +8,7 @@
>  
>  buildPythonPackage rec {
>    pname = "geomet";
> -  version = "1.0.0";
> +  version = "1.1.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
