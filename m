From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [treewide] unpin buildGoModule
Date: Wed, 10 Jul 2024 01:23:41 +0000
Message-ID: <325973.c2219294986@nixpkgs.nixlore.dev>
In-Reply-To: <325973@nixpkgs.nixlore.dev>
References: <325973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325973#issuecomment-2219294986
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs-review pr 325973
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/325973/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
   3a8792223f65..7d89e414f806  refs/pull/325973/head -> refs/nixpkgs-review/1
$ git worktree add /home/kirillvr/.cache/nixpkgs-review/pr-325973-1/nixpkgs 16e401f01842c5bb2499e78c1fe227f939c0c474
Preparing worktree (detached HEAD 16e401f01842)
Updating files: 100% (42144/42144), done.
HEAD is now at 16e401f01842 Merge pull request #325933 from NickCao/opentofu
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/kirillvr/.cache/nixpkgs-review/pr-325973-1/nixpkgs nixpkgs-overlays=/tmp/tmp_fw06qvg -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 7d89e414f80649be01b4b7c308718031f46278de
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/kirillvr/.cache/nixpkgs-review/pr-325973-1/nixpkgs nixpkgs-overlays=/tmp/tmp_fw06qvg -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
Nothing to be built.

```
