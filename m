From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-buildpackage: init at 0.9.37
Date: Fri, 04 Jul 2025 13:42:05 +0000
Message-ID: <381474.rc2185409488@nixpkgs.nixlore.dev>
In-Reply-To: <381474.patch.a41b6d921338@nixpkgs.nixlore.dev>
References: <381474@nixpkgs.nixlore.dev> <381474.patch.a41b6d921338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381474#discussion_r2185409488
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-buildpackage/package.nix b/pkgs/by-name/gi/git-buildpackage/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  coreutils,
> +  debian-devscripts,
> +  dpkg,
> +  fetchFromGitHub,
> +  git,
> +  lib,
> +  man,
> +  python3,

Use `python3Packages` instead.
