From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter313/flutter316: Fix aarch64-darwin
Date: Tue, 06 Feb 2024 20:28:50 +0000
Message-ID: <286750.c1930699437@nixpkgs.nixlore.dev>
In-Reply-To: <286750@nixpkgs.nixlore.dev>
References: <286750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286750#issuecomment-1930699437
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing to be built?

```
> nix-review pr --post-result --no-shell 286750
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/286750/head:refs/nixpkgs-review/1
remote: Enumerating objects: 39, done.
remote: Counting objects: 100% (24/24), done.
remote: Compressing objects: 100% (16/16), done.
remote: Total 39 (delta 9), reused 16 (delta 8), pack-reused 15
Unpacking objects: 100% (39/39), 33.82 KiB | 1018.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   a005075002c0..06de1cfb7824  master                -> refs/nixpkgs-review/0
 + a293fb72da29...e7a5feacab3a refs/pull/286750/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/siraben/.cache/nixpkgs-review/pr-286750/nixpkgs 06de1cfb78243da0acd25c11c5153a56fc322cd3
Preparing worktree (detached HEAD 06de1cfb7824)
Updating files: 100% (39362/39362), done.
HEAD is now at 06de1cfb7824 Merge pull request #255185 from StarGate01/nrfconnect
$ git merge --no-commit --no-ff e7a5feacab3ae7f824513a5b55ba1990e005e882
Automatic merge went well; stopped before committing as requested
Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/286750

Posting result comment on https://github.com/NixOS/nixpkgs/pull/286750
$ git worktree remove -f /Users/siraben/.cache/nixpkgs-review/pr-286750/nixpkgs
```
