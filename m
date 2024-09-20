From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geekbench-ai: init at 1.1.0
Date: Fri, 20 Sep 2024 01:39:11 +0000
Message-ID: <343152.c2362539727@nixpkgs.nixlore.dev>
In-Reply-To: <343152@nixpkgs.nixlore.dev>
References: <343152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343152#issuecomment-2362539727
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nixpkgs-review pr 343152
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/343152/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 + fae6bd4b9787...be2fcfc3422a refs/pull/343152/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/gavin/.cache/nixpkgs-review/pr-343152-2/nixpkgs 0d225baf85691bc591a6cfbe823ec35ec806cb4c
Preparing worktree (detached HEAD 0d225baf8569)
Updating files: 100% (43293/43293), done.
HEAD is now at 0d225baf8569 comma: 1.8.0 -> 1.9.0 (#342924)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/gavin/.cache/nixpkgs-review/pr-343152-2/nixpkgs nixpkgs-overlays=/tmp/tmpu2sgtlih -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
Terminated 
```
Well that's fun. `NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#geekbench-ai` works.
