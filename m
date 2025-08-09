From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sat, 09 Aug 2025 21:29:18 +0000
Message-ID: <384728.rc2264983124@nixpkgs.nixlore.dev>
In-Reply-To: <384728@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2264983124
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash-sdk/package.nix b/pkgs/by-name/xa/xash-sdk/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  wafConfigureFlags = [ "-T release" ] ++ lib.optionals stdenv.buildPlatform.is64bit [ "-8" ];
> +
> +  wafInstallFlags = [ "--destdir=${placeholder "out"}" ];
> +
> +  meta = {
> +    homepage = "https://github.com/FWGS/hlsdk-portable";
> +    description = "Portable crossplatform Half-Life SDK for GoldSource and Xash3D engines.";

```suggestion
    description = "Portable crossplatform Half-Life SDK for GoldSource and Xash3D engines";
```
Not end with a period (or any punctuation for that matter).
