From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pynetbox: 7.3.4 -> 7.4.0
Date: Thu, 08 Aug 2024 16:09:51 +0000
Message-ID: <333250.rc1709847022@nixpkgs.nixlore.dev>
In-Reply-To: <333250.patch.f5417608ad41@nixpkgs.nixlore.dev>
References: <333250@nixpkgs.nixlore.dev> <333250.patch.f5417608ad41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333250#discussion_r1709847022
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynetbox/default.nix b/pkgs/development/python-modules/pynetbox/default.nix
> @@ -12,14 +12,14 @@
> [...]
>      owner = "netbox-community";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-Ie309I19BhzASrmc3Ws1zV/BySc49AhFPNrNKQhTD0U=";
> +    hash = "sha256-JOUgQvOtvXRDM79Sp472OHPh1YEoA82T3R9aZFes8SI=";
>    };
>  
>    nativeBuildInputs = [ setuptools-scm ];

```suggestion
  build-system = [ setuptools-scm ];
```
