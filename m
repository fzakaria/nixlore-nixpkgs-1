From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-sessionizer: 0.3.2 -> 0.4.0-unstable-2024-02-06
Date: Sat, 10 Feb 2024 16:16:35 +0000
Message-ID: <287038.rc1485186650@nixpkgs.nixlore.dev>
In-Reply-To: <287038.patch.f4d5a7ba63d7@nixpkgs.nixlore.dev>
References: <287038@nixpkgs.nixlore.dev> <287038.patch.f4d5a7ba63d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287038#discussion_r1485186650
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -10,7 +10,8 @@
>  }: let
>  
>    name = "tmux-sessionizer";
> -  version = "0.3.2";
> +  # v0.4.1 is not released yet, but v0.4.0 has version discrepancy between Cargo.toml and Cargo.lock and does not build
> +  version = "unstable-2024-02-06";

These unstable versions are usually considered to be a version of their own - you should update the commit and PR title to reflect this (`tmux-sessionizer: 0.3.2 -> 0.4.0-unstable-2024-02-06`)

Also, by https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming we should include the last stable version.

```suggestion
  version = "0.4.0-unstable-2024-02-06";
```
