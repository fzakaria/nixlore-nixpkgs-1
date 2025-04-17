From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Thu, 17 Apr 2025 09:23:56 +0000
Message-ID: <398653.rc2048579970@nixpkgs.nixlore.dev>
In-Reply-To: <398653.patch.1d2a98cee9a4@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.patch.1d2a98cee9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2048579970
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
> @@ -65,19 +81,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  setupHook = ./setup-hook.sh;
> +
>    meta = {
>      description = "A portable open source (MIT-licensed) implementation of the OpenCL standard";

```suggestion
    description = "Portable open source (MIT-licensed) implementation of the OpenCL standard";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
