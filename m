From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Thu, 18 Apr 2024 08:58:10 +0000
Message-ID: <298561.rc1570308499@nixpkgs.nixlore.dev>
In-Reply-To: <298561@nixpkgs.nixlore.dev>
References: <298561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561#discussion_r1570308499
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/libtiff_and_tools.nix b/pkgs/development/libraries/libtiff/libtiff_and_tools.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Library and utilities for working with the TIFF image file format";

```suggestion
    description = "Library and utilities for working with the TIFF image file format (fork containing tools dropped in original libtiff version)";
```
