From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytest-mypy-plugins: 3.1.2 -> 3.2.0
Date: Wed, 01 Jan 2025 17:38:51 +0000
Message-ID: <368306.rc1900436716@nixpkgs.nixlore.dev>
In-Reply-To: <368306.patch.05a9e79220e0@nixpkgs.nixlore.dev>
References: <368306@nixpkgs.nixlore.dev> <368306.patch.05a9e79220e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368306#discussion_r1900436716
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-mypy-plugins/default.nix b/pkgs/development/python-modules/pytest-mypy-plugins/default.nix
> @@ -18,16 +18,16 @@
>  
>  buildPythonPackage rec {
>    pname = "pytest-mypy-plugins";
> -  version = "3.1.2";
> +  version = "3.2.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
