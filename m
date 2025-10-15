From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dragonflydb:_0.1.0_=E2=86=92_1.30.0?=
Date: Wed, 15 Oct 2025 01:37:37 +0000
Message-ID: <405608.rc2430897398@nixpkgs.nixlore.dev>
In-Reply-To: <405608.patch.7875abbe2043@nixpkgs.nixlore.dev>
References: <405608@nixpkgs.nixlore.dev> <405608.patch.7875abbe2043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405608#discussion_r2430897398
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
> @@ -27,13 +27,13 @@
>  
>  let
>    pname = "dragonflydb";
> -  version = "0.1.0";
> +  version = "1.30.0";

Can we bump this to [1.34.2](https://github.com/dragonflydb/dragonfly/releases/tag/v1.34.2)?
