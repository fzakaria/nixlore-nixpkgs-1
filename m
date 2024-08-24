From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:40:29 +0000
Message-ID: <336899.rc1729669679@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.7b602b545698@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.7b602b545698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729669679
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/videocr/default.nix b/pkgs/development/python-modules/videocr/default.nix
> @@ -11,14 +12,16 @@
> [...]
>    pname = "videocr";
>    version = "0.1.6";
> -  format = "setuptools";
> +  pyproject = true;
>  
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "1clifwczvhvbaw2spgxkkyqsbqh21vyfw3rh094pxfmq89ylyj63";

```suggestion
    hash = "...";
```
