From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restic: refactor, use finalAttrs pattern
Date: Fri, 21 Mar 2025 22:08:29 +0000
Message-ID: <391952.rc2008403514@nixpkgs.nixlore.dev>
In-Reply-To: <391952.rc2008399208@nixpkgs.nixlore.dev>
References: <391952@nixpkgs.nixlore.dev> <391952.rc2008399208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391952#discussion_r2008403514
X-GitHub-Login: nagy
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

Just to adhere to chronological usage ( bundle input for tests at the bottom ) . I can revert this change.
