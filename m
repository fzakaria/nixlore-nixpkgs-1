From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.moto: 5.0.3 -> 5.0.5; python311Packages.py-partiql-parser: 0.5.1 -> 0.5.4
Date: Tue, 09 Apr 2024 13:22:29 +0000
Message-ID: <302806.rc1557623326@nixpkgs.nixlore.dev>
In-Reply-To: <302806.patch.e7175bb727ac@nixpkgs.nixlore.dev>
References: <302806@nixpkgs.nixlore.dev> <302806.patch.e7175bb727ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302806#discussion_r1557623326
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-partiql-parser/default.nix b/pkgs/development/python-modules/py-partiql-parser/default.nix
> @@ -18,10 +19,11 @@ buildPythonPackage rec {
> [...]
>      rev = "refs/tags/${version}";
> -    hash = "sha256-BPap4f9ro269K50qpVlTiEPNyyMCvBHCr2obuSfuNos=";
> +    hash = "sha256-BSqc3xibStb3J6Rua4dDp/eRD5/ns/dU1vGa4vL1Cyo=";
>    };
>  
>    nativeBuildInputs = [
> +    hatchling
>      setuptools

```suggestion
```
We don't need `setuptools` anymore.
