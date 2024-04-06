From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juicefs: fix build
Date: Sat, 06 Apr 2024 10:40:07 +0000
Message-ID: <302005.rc1554564709@nixpkgs.nixlore.dev>
In-Reply-To: <302005.rc1554562325@nixpkgs.nixlore.dev>
References: <302005@nixpkgs.nixlore.dev> <302005.rc1554562325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302005#discussion_r1554564709
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/juicefs/default.nix b/pkgs/tools/filesystems/juicefs/default.nix
> @@ -1,10 +1,10 @@
>  { lib
> -, buildGoModule
> +, buildGo121Module

I added a note below the inputs, hope thats ok. if not lmk
