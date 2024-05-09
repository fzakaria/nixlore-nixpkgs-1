From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kratos: fix 'version' command
Date: Thu, 09 May 2024 13:33:39 +0000
Message-ID: <310145.rc1595460436@nixpkgs.nixlore.dev>
In-Reply-To: <310145.patch.8786fdec30a0@nixpkgs.nixlore.dev>
References: <310145@nixpkgs.nixlore.dev> <310145.patch.8786fdec30a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310145#discussion_r1595460436
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kratos/default.nix b/pkgs/applications/misc/kratos/default.nix
> @@ -1,8 +1,16 @@
> [...]
> +  buildGoModule,
> +  lib,
> +  stdenv
> +}:
> +let
>    pname = "kratos";
>    version = "1.1.0";
> +  commit = "f47675b82012e0ff74b05b9b7e713b3aa2fdda54";

Updating the commit hash every time is not worth it. Might as well use a dummy string.
