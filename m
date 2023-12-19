From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.djangorestframework-simplejwt: 5.3.0 -> 5.3.1
Date: Tue, 19 Dec 2023 07:17:54 +0000
Message-ID: <275298.rc1431007973@nixpkgs.nixlore.dev>
In-Reply-To: <275298.patch.1bca50d8fbd2@nixpkgs.nixlore.dev>
References: <275298@nixpkgs.nixlore.dev> <275298.patch.1bca50d8fbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275298#discussion_r1431007973
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework-simplejwt/default.nix b/pkgs/development/python-modules/djangorestframework-simplejwt/default.nix
> @@ -12,15 +12,15 @@
>  
>  buildPythonPackage rec {
>    pname = "djangorestframework-simplejwt";
> -  version = "5.3.0";
> +  version = "5.3.1";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/jazzband/djangorestframework-simplejwt/blob/8ae34dd128ef8c5a79d4632e29fa82162bc9a787/CHANGELOG.md?plain=1#L4
