From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.74.6 -> 2.77.3
Date: Sat, 28 Dec 2024 15:33:23 +0000
Message-ID: <368503.c2564363268@nixpkgs.nixlore.dev>
In-Reply-To: <368503@nixpkgs.nixlore.dev>
References: <368503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368503#issuecomment-2564363268
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to review these right away, but my nixpkgs-review is acting up:
```
$ git worktree remove -f /home/bart/.cache/nixpkgs-review/pr-368503-5/nixpkgs
fatal: '/home/bart/.cache/nixpkgs-review/pr-368503-5/nixpkgs' is not a working tree
Failed to remove worktree at /home/bart/.cache/nixpkgs-review/pr-368503-5/nixpkgs. Please remove it manually. Git failed with: 128
```
I tried ``rm -rf /home/bart/.cache/nixpkgs-review``, but that doesn't help.

On each subsequent run the number of the worktree it tries to remove increases:
```
$ git worktree remove -f /home/bart/.cache/nixpkgs-review/pr-368503-6/nixpkgs
fatal: '/home/bart/.cache/nixpkgs-review/pr-368503-6/nixpkgs' is not a working tree
Failed to remove worktree at /home/bart/.cache/nixpkgs-review/pr-368503-6/nixpkgs. Please remove it manually. Git failed with: 128
```
