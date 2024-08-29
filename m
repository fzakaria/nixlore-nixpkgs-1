From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycaption: 2.2.11 -> 2.2.12
Date: Thu, 29 Aug 2024 17:27:04 +0000
Message-ID: <338219.rc1736780021@nixpkgs.nixlore.dev>
In-Reply-To: <338219.patch.5f5e0589c809@nixpkgs.nixlore.dev>
References: <338219@nixpkgs.nixlore.dev> <338219.patch.5f5e0589c809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338219#discussion_r1736780021
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycaption/default.nix b/pkgs/development/python-modules/pycaption/default.nix
> @@ -24,7 +24,7 @@ buildPythonPackage rec {
>      owner = "pbs";
>      repo = "pycaption";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-ae3aldx/8nRnqut7py2KmqETQuAUt2wpDwFA/30UiGg=";
> +    hash = "sha256-vdSoqNWEubK0np14EiI/hRbrEx0722qg6Ggcpmhz8FM=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
