From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] gitlab: 17.5.2 -> 17.5.4
Date: Wed, 11 Dec 2024 13:02:54 +0000
Message-ID: <364219.rc1880160848@nixpkgs.nixlore.dev>
In-Reply-To: <364219.patch.f9da8c6fcb95@nixpkgs.nixlore.dev>
References: <364219@nixpkgs.nixlore.dev> <364219.patch.f9da8c6fcb95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364219#discussion_r1880160848
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
> @@ -1,15 +1,15 @@
>  {
> -  "version": "17.5.2",
> -  "repo_hash": "08mx9xbl6cagzp36qwzz1zab5w8y2x4yhy3x5hqv1qwbrjrlcxjd",
> +  "version": "17.5.4",
> +  "repo_hash": "sha256-hKG9IZthAJc99wogi8K/4PgM5zTs525jKDZP9k6Clt0=",

The hash is now in a different format as nix-universal-prefetch threw an error and I generated the hash with `nix flake prefetch`. I'll soon prepare a PR to switch the update script to `nix flake prefetch` as nix-univeral-prefetch is also dropped because it's not maintainted anymore.
