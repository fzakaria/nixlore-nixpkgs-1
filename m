From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: update to fuse3
Date: Mon, 26 Feb 2024 15:55:34 +0000
Message-ID: <291585.rc1502855918@nixpkgs.nixlore.dev>
In-Reply-To: <291585.rc1502814889@nixpkgs.nixlore.dev>
References: <291585@nixpkgs.nixlore.dev> <291585.rc1502814889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291585#discussion_r1502855918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, buildGoModule, fetchFromGitHub, buildPackages, installShellFiles
>  , makeWrapper
> -, enableCmount ? true, fuse, macfuse-stubs
> +, enableCmount ? true, fuse, fuse3, macfuse-stubs

I tried that but then the cgo fuse part is no longer compiling. See the link to the workflow, too.
