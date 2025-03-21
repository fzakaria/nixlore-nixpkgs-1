From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restic: refactor, use finalAttrs pattern
Date: Fri, 21 Mar 2025 22:06:45 +0000
Message-ID: <391952.rc2008399208@nixpkgs.nixlore.dev>
In-Reply-To: <391952.patch.094728aa303a@nixpkgs.nixlore.dev>
References: <391952@nixpkgs.nixlore.dev> <391952.patch.094728aa303a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391952#discussion_r2008399208
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
> @@ -1,35 +1,35 @@
> [...]
> +  stdenv,
>    buildGoModule,
>    fetchFromGitHub,
>    installShellFiles,
>    makeWrapper,
> -  nixosTests,
>    rclone,
> +  nixosTests,

Why unnecessarily move this?
