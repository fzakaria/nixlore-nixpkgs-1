From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bespon: 0.6.0 -> 0.7.0
Date: Fri, 20 Oct 2023 12:02:46 +0000
Message-ID: <261822.rc1366881589@nixpkgs.nixlore.dev>
In-Reply-To: <261822.patch.e6c137461126@nixpkgs.nixlore.dev>
References: <261822@nixpkgs.nixlore.dev> <261822.patch.e6c137461126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261822#discussion_r1366881589
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bespon/default.nix b/pkgs/development/python-modules/bespon/default.nix
> @@ -1,18 +1,20 @@
>  { lib
>  , buildPythonPackage
>  , fetchPypi
> +, python3Packages

```suggestion
, setuptools
```
