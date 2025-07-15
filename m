From: "geodic" <geodic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tabby-terminal: init at 1.0.233
Date: Tue, 15 Jul 2025 11:56:36 +0000
Message-ID: <425256.rc2207282526@nixpkgs.nixlore.dev>
In-Reply-To: <425256.rc2206471609@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev> <425256.rc2206471609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256#discussion_r2207282526
X-GitHub-Login: geodic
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

Okay, I just packaged it with the unstable versioning you described.
