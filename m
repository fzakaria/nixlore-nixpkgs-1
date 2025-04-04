From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .git-blame-ignore-revs: add missing treewide format
Date: Fri, 04 Apr 2025 19:10:29 +0000
Message-ID: <396089.rc2029311254@nixpkgs.nixlore.dev>
In-Reply-To: <396089.patch.29b4bd39acb5@nixpkgs.nixlore.dev>
References: <396089@nixpkgs.nixlore.dev> <396089.patch.29b4bd39acb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396089#discussion_r2029311254
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -251,3 +251,6 @@ fd14c067813572afc03ddbf7cdedc3eab5a59954
>  
>  # treewide format of all Nix files
>  374e6bcc403e02a35e07b650463c01a52b13a7c8 # !autorebase nix-shell --run treefmt
> +
> +# treewide format of inactive Nix files (https://github.com/NixOS/nixpkgs/pull/364000)
> +9798dad2afacacb4cfdce8dfed1493e3d4c08457

This is neither a formatting commit nor a commit in any Nixpkgs branch, and all treewide formats have already been added before 😅

https://github.com/nixos/nixpkgs/commit/9798dad2afacacb4cfdce8dfed1493e3d4c08457
