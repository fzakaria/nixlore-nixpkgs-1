From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Fri, 19 Apr 2024 16:32:59 +0000
Message-ID: <298561.rc1572638011@nixpkgs.nixlore.dev>
In-Reply-To: <298561.rc1570308499@nixpkgs.nixlore.dev>
References: <298561@nixpkgs.nixlore.dev> <298561.rc1570308499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561#discussion_r1572638011
X-GitHub-Login: Yarny0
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

Done.
