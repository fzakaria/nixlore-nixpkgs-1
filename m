From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tabby-terminal: init at 1.0.233
Date: Tue, 15 Jul 2025 11:01:21 +0000
Message-ID: <425256.rc2207159854@nixpkgs.nixlore.dev>
In-Reply-To: <425256.rc2206471609@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev> <425256.rc2206471609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256#discussion_r2207159854
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,230 @@
> [...]
> +  fetchFromGitHub,
> +  fetchurl,
> +  fetchYarnDeps,
> +  nodejs,
> +  yarn,
> +  git,
> +  patch-package,
> +  electron_32,

You still can package those commits (and set version string to TAG-unstable-YYYY-MM-DD, where TAG is the latest tag)
