From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rope: 1.9.0 -> 1.12.0
Date: Thu, 07 Mar 2024 21:47:44 +0000
Message-ID: <287026.rc1516876828@nixpkgs.nixlore.dev>
In-Reply-To: <287026.patch.ae09161a5bf7@nixpkgs.nixlore.dev>
References: <287026@nixpkgs.nixlore.dev> <287026.patch.ae09161a5bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287026#discussion_r1516876828
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "rope";
> -  version = "1.9.0";
> +  version = "1.12.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
