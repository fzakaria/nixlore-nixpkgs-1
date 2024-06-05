From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.import-expression: 1.1.5 -> 2.0.0; python312Packages.jishaku: 2.5.2 -> 2.5.1-unstable-2024-05-29
Date: Wed, 05 Jun 2024 04:52:57 +0000
Message-ID: <316734.rc1626942958@nixpkgs.nixlore.dev>
In-Reply-To: <316734.patch.5e01cb239fa9@nixpkgs.nixlore.dev>
References: <316734@nixpkgs.nixlore.dev> <316734.patch.5e01cb239fa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316734#discussion_r1626942958
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
> @@ -6,26 +6,29 @@
> [...]
> -    hash = "sha256-mVlYj8/I3LFEoHJRds/vbCjH2x/C1oNiUCXmh1FtQME=";
> +    hash = "sha256-Biw7dIOPKbDcqYJSCyeqC/seREcVihSZuaKNFfgjTew=";
>    };
>  
>    build-system = [ setuptools ];
> -  dependencies = [ astunparse ];
> +  dependencies = [
> +    astunparse

https://github.com/ioistired/import-expression/blob/e1b5c76912898dc6d34af7057283d0c9dcc226c0/setup.py#L127-L129

This dependency is no longer needed 
```suggestion

```
