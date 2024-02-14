From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: unstable-2023-11-20 -> 0.9.3
Date: Wed, 14 Feb 2024 09:18:23 +0000
Message-ID: <288698.rc1489151936@nixpkgs.nixlore.dev>
In-Reply-To: <288698.rc1488854669@nixpkgs.nixlore.dev>
References: <288698@nixpkgs.nixlore.dev> <288698.rc1488854669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288698#discussion_r1489151936
X-GitHub-Login: SuperSandro2000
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

But this isn't Darwin specific, is it?
