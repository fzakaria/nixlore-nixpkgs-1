From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/spiped: init
Date: Mon, 21 Oct 2024 08:20:18 +0000
Message-ID: <350171.rc1808314220@nixpkgs.nixlore.dev>
In-Reply-To: <350171.patch.9d9341a72b29@nixpkgs.nixlore.dev>
References: <350171@nixpkgs.nixlore.dev> <350171.patch.9d9341a72b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350171#discussion_r1808314220
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/spiped/default.nix b/pkgs/tools/networking/spiped/default.nix
> @@ -1,11 +1,18 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "spiped";
>    version = "1.6.2";
>  
>    src = fetchurl {
> -    url    = "https://www.tarsnap.com/spiped/${pname}-${version}.tgz";
> +    url = "https://www.tarsnap.com/spiped/${pname}-${version}.tgz";
>      sha256 = "sha256-BdRofRLRHX+YiNQ/PYDFQbdyHJhwONCF9xyRuwYgRWc=";

Optional:
```suggestion
    hash = "sha256-BdRofRLRHX+YiNQ/PYDFQbdyHJhwONCF9xyRuwYgRWc=";
```
