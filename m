From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openafs:_1.8.12_=E2=86=92_1.8.13?=
Date: Thu, 14 Nov 2024 19:25:27 +0000
Message-ID: <354660.rc1842778753@nixpkgs.nixlore.dev>
In-Reply-To: <354660.rc1842133305@nixpkgs.nixlore.dev>
References: <354660@nixpkgs.nixlore.dev> <354660.rc1842133305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354660#discussion_r1842778753
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/srcs.nix b/pkgs/servers/openafs/1.8/srcs.nix
> @@ -1,16 +1,16 @@
>  { fetchurl }:
>  rec {
> -  version = "1.8.12";
> +  version = "1.8.12.2";

Oops, fixed.
