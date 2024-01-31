From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] louvain-community: fix the build against `gcc-13`
Date: Wed, 31 Jan 2024 22:45:58 +0000
Message-ID: <284795.rc1473571446@nixpkgs.nixlore.dev>
In-Reply-To: <284795.rc1473568195@nixpkgs.nixlore.dev>
References: <284795@nixpkgs.nixlore.dev> <284795.rc1473568195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284795#discussion_r1473571446
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/louvain-community/package.nix b/pkgs/by-name/lo/louvain-community/package.nix
> @@ -1,22 +1,26 @@
>  { stdenv
>  , fetchFromGitHub
> +, fetchpatch

Oh, great catch! I keep forgetting about stale imports. Pushed the removal.
