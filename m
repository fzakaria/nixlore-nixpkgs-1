From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sun, 15 Mar 2026 03:41:43 +0000
Message-ID: <363992.rc2936197670@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc2914484772@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc2914484772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2936197670
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    hash = "sha256-7JPlBAojt9vp7HfrSnzNqYIIVteFG/L2F/NnO2NUy28";
> +  };
> +
> +  patchedSurfer = buildNpmPackage {
> +    pname = "surfer-patched";
> +    version = "0-unstable-2026-01-25";
> +
> +    src = fetchFromGitHub {

UPDATE: I didn't quite get my head around to fixing this (I have, but I haven't), But I am still working on this.
