From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: init
Date: Tue, 04 Mar 2025 19:57:49 +0000
Message-ID: <384857.c2698764313@nixpkgs.nixlore.dev>
In-Reply-To: <384857@nixpkgs.nixlore.dev>
References: <384857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857#issuecomment-2698764313
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brief notes from todays Nix formatting team meeting:
- `.git/index` not great, also doesn't work for `git worktrees`
  - @jfly: Dreaming of `nix fmt` passing a project root (also see [prj-spec](https://github.com/numtide/prj-spec/blob/main/PRJ_SPEC.md))
- @Matt: More dynamic root
  - git rev-parse --show-top-level
  - @jfly: Sounds reasonable, treefmt issue?
    - @Matt: Will do!
- Approved by all, merging!
