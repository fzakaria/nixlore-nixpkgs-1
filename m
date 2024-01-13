From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_solana-cli:_1.14.23_=E2=86=92_1.16.27?=
Date: Sat, 13 Jan 2024 21:51:53 +0000
Message-ID: <280788.c1890777338@nixpkgs.nixlore.dev>
In-Reply-To: <280788@nixpkgs.nixlore.dev>
References: <280788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280788#issuecomment-1890777338
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output of ``nixpkgs-review pr 280788``
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/280788/head:refs/nixpkgs-review/1
remote: Enumerating objects: 106, done.
remote: Counting objects: 100% (90/90), done.
remote: Compressing objects: 100% (28/28), done.
remote: Total 48 (delta 37), reused 28 (delta 18), pack-reused 0
Unpacking objects: 100% (48/48), 8.60 KiB | 4.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   d431d30e0bba..e0d20bfe6c1f  master     -> refs/nixpkgs-review/0
$ git worktree add /home/aikoo7/.cache/nixpkgs-review/pr-280788-4/nixpkgs e0d20bfe6c1f4fc3eb2e20799133fb5d2256ad9d
Preparing worktree (detached HEAD e0d20bfe6c1f)
Updating files: 100% (38928/38928), done.
HEAD is now at e0d20bfe6c1f Merge pull request #280771 from uku3lig/osu-lazer-2024-113
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/aikoo7/.cache/nixpkgs-review/pr-280788-4/nixpkgs nixpkgs-overlays=/tmp/tmp95yi7ze0 -qaP --xml --out-path --show-trace --no-allow-import-from-derivationhttps://github.com/NixOS/nixpkgs/pull/280788 failed to build: Failed to list packages: nix-env failed with exit code -9
$ git worktree remove -f /home/aikoo7/.cache/nixpkgs-review/pr-280788-4/nixpkgs
```
