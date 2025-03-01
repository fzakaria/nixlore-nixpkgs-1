From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sat, 01 Mar 2025 19:47:06 +0000
Message-ID: <384728.rc1976481081@nixpkgs.nixlore.dev>
In-Reply-To: <384728.patch.49db235ed17c@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.patch.49db235ed17c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r1976481081
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +        } : "$out/lib"
> +    ''
> +    + lib.optionalString buildXashSdk ''cp -TR ${xash-sdk}/valve $out/opt/valve'';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/FWGS/xash3d-fwgs";
> +    description = "Xash3D FWGS engine";
> +    license = licenses.free;

```suggestion
    license = licenses.gpl3Plus;
```
https://github.com/FWGS/xash3d-fwgs/blob/master/filesystem/VFileSystem009.cpp#L1-L14
