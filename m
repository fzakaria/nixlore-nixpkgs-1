From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drumkv1: 0.9.23 -> 1.0.0 (+fix LV2 Qt UI issues)
Date: Sun, 12 Jan 2025 20:26:01 +0000
Message-ID: <326887.rc1912530224@nixpkgs.nixlore.dev>
In-Reply-To: <326887.patch.99df3b541cfa@nixpkgs.nixlore.dev>
References: <326887@nixpkgs.nixlore.dev> <326887.patch.99df3b541cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326887#discussion_r1912530224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/drumkv1/default.nix b/pkgs/applications/audio/drumkv1/default.nix
> @@ -1,24 +1,58 @@
> [...]
> -  version = "0.9.23";
> +  version = "1.0.0";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/drumkv1/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-gNscsqGpEfU1CNJDlBAzum9M0vzJSm6Wx5b/zhOt+sk=";
> +    url = "mirror://sourceforge/drumkv1/drumkv1-${version}.tar.gz";
> +    sha256 = "sha256-vi//84boqaVxC/KCg+HF76vB4Opch02LU4RtbVaxaX4=";

```suggestion
    hash = "sha256-vi//84boqaVxC/KCg+HF76vB4Opch02LU4RtbVaxaX4=";
```
