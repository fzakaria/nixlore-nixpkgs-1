From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: 0.2.8 -> 0.3.1
Date: Thu, 02 Nov 2023 12:22:50 +0000
Message-ID: <264957.rc1380020886@nixpkgs.nixlore.dev>
In-Reply-To: <264957.patch.81e926c88b0d@nixpkgs.nixlore.dev>
References: <264957@nixpkgs.nixlore.dev> <264957.patch.81e926c88b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264957#discussion_r1380020886
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -22,74 +23,41 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-cfQQ+PaInUB6B61sZ9iS/zt3L6Vc/vPOJTtEwR0BLco=";
> +    sha256 = "sha256-5HJ/ht5L1M6KWsQST2b36kz5RDiG2rMXOMS6O5H9R30=";
>    };
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;

This can be changed to ``lockFile = "${src}/Cargo.lock";`` and then you don't need to include the Cargo.lock in nixpkgs.
