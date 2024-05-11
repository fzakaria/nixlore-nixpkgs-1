From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kratos: fix 'version' command
Date: Sat, 11 May 2024 01:32:22 +0000
Message-ID: <310145.rc1597326014@nixpkgs.nixlore.dev>
In-Reply-To: <310145.rc1595460436@nixpkgs.nixlore.dev>
References: <310145@nixpkgs.nixlore.dev> <310145.rc1595460436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310145#discussion_r1597326014
X-GitHub-Login: MrMebelMan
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

Okay, I'll just remove it - it will say undefined as before
