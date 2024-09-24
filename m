From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] odoo: fix tests and update
Date: Tue, 24 Sep 2024 11:59:22 +0000
Message-ID: <344173.rc1773200731@nixpkgs.nixlore.dev>
In-Reply-To: <344173.patch.e1883b3e81a8@nixpkgs.nixlore.dev>
References: <344173@nixpkgs.nixlore.dev> <344173.patch.e1883b3e81a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344173#discussion_r1773200731
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odoo/package.nix b/pkgs/by-name/od/odoo/package.nix
> @@ -38,8 +38,7 @@ in python.pkgs.buildPythonApplication rec {
>      hash = "sha256-blibGJyaz+MxMazOXhPbGBAJWZoGubirwSnjVYyLBJs="; # odoo
>    };
>  
> -  # needs some investigation
> -  doCheck = false;
> +  doCheck = true;

```suggestion
```
That's the default.
