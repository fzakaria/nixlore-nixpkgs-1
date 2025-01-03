From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix gcc14
Date: Fri, 03 Jan 2025 14:30:30 +0000
Message-ID: <369729.rc1901837449@nixpkgs.nixlore.dev>
In-Reply-To: <369729.patch.aa1203429f56@nixpkgs.nixlore.dev>
References: <369729@nixpkgs.nixlore.dev> <369729.patch.aa1203429f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369729#discussion_r1901837449
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -1,52 +1,218 @@
> [...]
> +        ]
> +      }"
> +      --prefix LIBGL_DRIVERS_PATH : "${mesa.drivers}/lib/dri"
> +      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
> +    )
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
