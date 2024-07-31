From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.av: 12.2.0 -> 12.3.0
Date: Wed, 31 Jul 2024 07:22:48 +0000
Message-ID: <331090.rc1698026564@nixpkgs.nixlore.dev>
In-Reply-To: <331090.patch.0668949c668d@nixpkgs.nixlore.dev>
References: <331090@nixpkgs.nixlore.dev> <331090.patch.0668949c668d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331090#discussion_r1698026564
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
> @@ -17,24 +17,25 @@
> [...]
> +  version = "12.3.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.7";
> +  disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner = "mikeboers";

```suggestion
    owner = "PyAV-Org";
```
