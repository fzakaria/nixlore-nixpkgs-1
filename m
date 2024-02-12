From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{aiobotocore, aioboto3}: update
Date: Mon, 12 Feb 2024 05:49:23 +0000
Message-ID: <288209.rc1485768104@nixpkgs.nixlore.dev>
In-Reply-To: <288209.patch.f753ca8307e2@nixpkgs.nixlore.dev>
References: <288209@nixpkgs.nixlore.dev> <288209.patch.f753ca8307e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288209#discussion_r1485768104
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
> @@ -16,27 +17,22 @@
> [...]
> +  version = "2.11.2";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner = "aio-libs";
>      repo = pname;

```suggestion
    repo = "aiobotocore";
```
https://github.com/NixOS/nixpkgs/issues/277994
