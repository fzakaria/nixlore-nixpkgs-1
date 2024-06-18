From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.color-operations: 0.1.3 -> 0.1.4
Date: Tue, 18 Jun 2024 14:15:03 +0000
Message-ID: <320527.rc1644546030@nixpkgs.nixlore.dev>
In-Reply-To: <320527.patch.235c5134de61@nixpkgs.nixlore.dev>
References: <320527@nixpkgs.nixlore.dev> <320527.patch.235c5134de61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320527#discussion_r1644546030
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/color-operations/default.nix b/pkgs/development/python-modules/color-operations/default.nix
> @@ -1,35 +1,40 @@
> [...]
> -  nativeBuildInputs = [
> +  build-system = [
>      cython
>      setuptools
>    ];
>  
> -  propagatedBuildInputs = [ oldest-supported-numpy ];
> +  dependencies = [ oldest-supported-numpy ];

```suggestion
  dependencies = [ numpy ];
```
https://github.com/vincentsarago/color-operations/blob/d76a3464bef29e7c2ac29534f474f1f5229237d1/setup.py#L94
