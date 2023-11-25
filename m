From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.6.1 -> 2.7.0
Date: Sat, 25 Nov 2023 14:45:32 +0000
Message-ID: <269758.rc1405128912@nixpkgs.nixlore.dev>
In-Reply-To: <269758@nixpkgs.nixlore.dev>
References: <269758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269758#discussion_r1405128912
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbgcode/default.nix b/pkgs/development/libraries/libbgcode/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  inherit src;
> +  pname = "libbgcode";
> +  version = "2023-11-16";
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  buildInputs = [ heatshrink zlib boost catch2 ];

for better readability put each arg on a seperate line
