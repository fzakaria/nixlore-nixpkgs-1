From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.homematicip: 1.1.7 -> 2.0.1.1
Date: Tue, 06 May 2025 16:05:17 +0000
Message-ID: <387218.rc2075801708@nixpkgs.nixlore.dev>
In-Reply-To: <387218.patch.865025a0f332@nixpkgs.nixlore.dev>
References: <387218@nixpkgs.nixlore.dev> <387218.patch.865025a0f332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387218#discussion_r2075801708
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/homematicip/default.nix b/pkgs/development/python-modules/homematicip/default.nix
> @@ -1,35 +1,31 @@
> [...]
> +  setuptools,
>    websockets,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "homematicip";
> -  version = "1.1.7";
> +  version = "2.0.0";

```suggestion
  version = "2.0.1.1";
```
