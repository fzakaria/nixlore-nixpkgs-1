From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mkdocs-autorefs: 1.2.0 -> 1.3.0
Date: Sat, 18 Jan 2025 21:33:33 +0000
Message-ID: <374654.rc1921209619@nixpkgs.nixlore.dev>
In-Reply-To: <374654.patch.715fb9970008@nixpkgs.nixlore.dev>
References: <374654@nixpkgs.nixlore.dev> <374654.patch.715fb9970008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374654#discussion_r1921209619
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-autorefs/default.nix b/pkgs/development/python-modules/mkdocs-autorefs/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "mkdocs-autorefs";
> -  version = "1.2.0";
> +  version = "1.3.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
