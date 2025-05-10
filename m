From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dragonflydb:_0.1.0_=E2=86=92_1.30.0?=
Date: Sat, 10 May 2025 20:08:34 +0000
Message-ID: <405608.rc2083281029@nixpkgs.nixlore.dev>
In-Reply-To: <405608.patch.7875abbe2043@nixpkgs.nixlore.dev>
References: <405608@nixpkgs.nixlore.dev> <405608.patch.7875abbe2043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405608#discussion_r2083281029
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
> @@ -27,13 +27,13 @@
> [...]
> +  version = "1.29.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = "dragonfly";
>      rev = "v${version}";
> -    hash = "sha256-P6WMW/n+VezWDXGagT4B+ZYyCp8oufDV6MTrpKpLZcs=";
> +    hash = "sha256-70e9c82e1db30e8cddde260ccf8c0fb6f41b1ff6e1360b23879f81737948eca7";

This hash is incorrect. For v1.29.0, the correct hash is `sha256-CPYJzjlkedvGToXh+smNauujkbHhmy9rwnWFXYDEoi0=`; for v1.30.0 (if you would like to upgrade to that instead), the correct hash is `sha256-3n6os0olip22JayJGQZLCKjBkIQA0pko6Ja2p8NpeY4=`.
