From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: unstable-2023-11-20 -> 0.9.3
Date: Wed, 14 Feb 2024 03:56:14 +0000
Message-ID: <288698.rc1488854669@nixpkgs.nixlore.dev>
In-Reply-To: <288698.patch.fa9b05bc7907@nixpkgs.nixlore.dev>
References: <288698@nixpkgs.nixlore.dev> <288698.patch.fa9b05bc7907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288698#discussion_r1488854669
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
>        --replace '"fzf"' '"${fzf}/bin/fzf"'
>    '';
>  
> -  cargoSha256 = "sha256-JRWlHwPFqNC/IIKQqRQszx4HHW1XsmROA67KmnxkmWQ=";
> +  cargoSha256 = "sha256-1ptx6AE6Q47w2AP4f5xjYUg9EnWae+0NTZvFQZh9PV8=";

```
error: hash mismatch in fixed-output derivation '/nix/store/bq4w81f9q5dwdbvmnflcxfkaffas35dc-zoxide-0.9.3-vendor.tar.gz.drv':
         specified: sha256-1ptx6AE6Q47w2AP4f5xjYUg9EnWae+0NTZvFQZh9PV8=
            got:    sha256-fNAS2pCt3Oxz8qyn6GnJpx3Tq/EyPzbwns28tKeMqf0=
```
