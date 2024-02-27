From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.huggingface-hub: 0.20.3 -> 0.21.2
Date: Tue, 27 Feb 2024 13:32:34 +0000
Message-ID: <291796.rc1504240965@nixpkgs.nixlore.dev>
In-Reply-To: <291796.patch.5856e184f8a3@nixpkgs.nixlore.dev>
References: <291796@nixpkgs.nixlore.dev> <291796.patch.5856e184f8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291796#discussion_r1504240965
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "huggingface-hub";
> -  version = "0.20.3";
> +  version = "0.21.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
Let's replace the legacy parameter.
