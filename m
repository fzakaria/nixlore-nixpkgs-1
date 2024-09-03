From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Tue, 03 Sep 2024 20:03:32 +0000
Message-ID: <302959.rc1742618138@nixpkgs.nixlore.dev>
In-Reply-To: <302959.patch.798293f5ace1@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.patch.798293f5ace1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1742618138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
> @@ -57,6 +67,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    cp documentation/*.pdf $doc
> +  '';
> +
> +  postFixup = ''
> +    mv $out/{share,lib,etc} $bin
> +    find $out
> +    echo
> +    find $bin

```suggestion
```
