From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rustic: init module
Date: Tue, 14 Jan 2025 16:27:01 +0000
Message-ID: <372935.rc1915186996@nixpkgs.nixlore.dev>
In-Reply-To: <372935.patch.e0ae370dab9f@nixpkgs.nixlore.dev>
References: <372935@nixpkgs.nixlore.dev> <372935.patch.e0ae370dab9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372935#discussion_r1915186996
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -99,6 +99,8 @@
>  
>  - [git-worktree-switcher](https://github.com/mateusauler/git-worktree-switcher), switch between git worktrees with speed. Available as [programs.git-worktree-switcher](#opt-programs.git-worktree-switcher.enable)
>  
> +- [rustic](https://github.com/rustic-rs/rustic), a Rust-based backup tool. Available as [services.rustic](#opt-services.rustic.enable).

As this module is quite complex, IMO it necessitates some unit tests.
