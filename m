From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fontparts: 0.12.3 -> 0.12.4
Date: Sun, 27 Apr 2025 14:30:34 +0000
Message-ID: <398637.rc2062643617@nixpkgs.nixlore.dev>
In-Reply-To: <398637.patch.89f75794126b@nixpkgs.nixlore.dev>
References: <398637@nixpkgs.nixlore.dev> <398637.patch.89f75794126b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398637#discussion_r2062643617
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fontparts/default.nix b/pkgs/development/python-modules/fontparts/default.nix
> @@ -20,14 +20,14 @@
>  
>  buildPythonPackage rec {
>    pname = "fontparts";
> -  version = "0.12.3";
> +  version = "0.12.4";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
