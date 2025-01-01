From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.superqt: 0.6.7 -> 0.7.0
Date: Wed, 01 Jan 2025 18:04:45 +0000
Message-ID: <365436.rc1900439976@nixpkgs.nixlore.dev>
In-Reply-To: <365436.patch.973c08ecd4ab@nixpkgs.nixlore.dev>
References: <365436@nixpkgs.nixlore.dev> <365436.patch.973c08ecd4ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365436#discussion_r1900439976
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/superqt/default.nix b/pkgs/development/python-modules/superqt/default.nix
> @@ -18,16 +18,16 @@
>  
>  buildPythonPackage rec {
>    pname = "superqt";
> -  version = "0.6.7";
> +  version = "0.7.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
