From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.art: 6.2 -> 6.3
Date: Fri, 20 Sep 2024 04:55:02 +0000
Message-ID: <343170.rc1767981424@nixpkgs.nixlore.dev>
In-Reply-To: <343170.patch.58f8d27e0af7@nixpkgs.nixlore.dev>
References: <343170@nixpkgs.nixlore.dev> <343170.patch.58f8d27e0af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343170#discussion_r1767981424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/art/default.nix b/pkgs/development/python-modules/art/default.nix
> @@ -6,14 +6,14 @@
>  
>  buildPythonPackage rec {
>    pname = "art";
> -  version = "6.2";
> +  version = "6.3";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and specify `build-system`
