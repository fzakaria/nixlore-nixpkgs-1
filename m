From: "junglerobba" <junglerobba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-sessionizer: 0.3.2 -> 0.4.0-unstable-2024-02-06
Date: Sat, 10 Feb 2024 10:25:42 +0000
Message-ID: <287038.rc1485048181@nixpkgs.nixlore.dev>
In-Reply-To: <287038.rc1485044430@nixpkgs.nixlore.dev>
References: <287038@nixpkgs.nixlore.dev> <287038.rc1485044430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287038#discussion_r1485048181
X-GitHub-Login: junglerobba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -10,7 +10,7 @@
>  }: let
>  
>    name = "tmux-sessionizer";
> -  version = "0.3.2";
> +  version = "0.4.1";

0.4.0 doesn't build because of a version mismatch in Cargo.lock, so the options I see are either to set version to 0.4.0 but pin it to this commit https://github.com/jrmoulton/tmux-sessionizer/commit/79ab43a4087aa7e4e865cab6a181dfd24c6e7a90 (which would mean the package version and the output of `tms --version` don't match), or ask the project to tag a release
