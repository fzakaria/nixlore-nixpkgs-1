From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.37.0 -> 0.39.0
Date: Mon, 18 Aug 2025 10:17:58 +0000
Message-ID: <420463.rc2281967094@nixpkgs.nixlore.dev>
In-Reply-To: <420463.rc2177457894@nixpkgs.nixlore.dev>
References: <420463@nixpkgs.nixlore.dev> <420463.rc2177457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420463#discussion_r2281967094
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
> @@ -4,7 +4,7 @@
>    buildGoModule,
>    fetchFromGitHub,
>    makeWrapper,
> -  llvmPackages,
> +  llvmPackages_20,

Sorry for my delayed response. nixpkgs typically update LLVM faster than tinygo releases which leaves our tinygo broken. It happened a few times and I think it would be better to use a fixed version for each release.
