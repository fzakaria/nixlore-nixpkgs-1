From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jprofiler: update icon hash
Date: Tue, 12 Mar 2024 21:00:25 +0000
Message-ID: <293628.c1992578258@nixpkgs.nixlore.dev>
In-Reply-To: <293628@nixpkgs.nixlore.dev>
References: <293628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293628#issuecomment-1992578258
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried nixpkgs-review

```
nixpkgs-review pr 293628


$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/293628/head:refs/nixpkgs-review/1
remote: Enumerating objects: 579, done.
remote: Counting objects: 100% (549/549), done.
remote: Compressing objects: 100% (266/266), done.
remote: Total 579 (delta 360), reused 388 (delta 266), pack-reused 30
Receiving objects: 100% (579/579), 741.39 KiB | 5.49 MiB/s, done.
Resolving deltas: 100% (366/366), completed with 109 local objects.
From https://github.com/NixOS/nixpkgs
   27438b81b1ab..e5061c12914d  master                -> refs/nixpkgs-review/0
 + 112a71eef740...f79a81770f57 refs/pull/293628/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/kirillvr/.cache/nixpkgs-review/pr-293628-1/nixpkgs e5061c12914dbd75c4d9bf3be3a528079f25751a
Preparing worktree (detached HEAD e5061c12914d)
Updating files: 100% (40432/40432), done.
HEAD is now at e5061c12914d Merge pull request #295296 from r-ryantm/auto-update/b3sum
$ git merge --no-commit --no-ff f79a81770f57635c5662711fb7c5ee6c770fc9df
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/kirillvr/.cache/nixpkgs-review/pr-293628-1/nixpkgs nixpkgs-overlays=/tmp/tmptj4qqi4h --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/kirillvr/.cache/nixpkgs-review/pr-293628-1/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/335yc5kq0iydcb9k24vqbgp6ks7lr35l-header-product-jprofiler-2x-24bc4d84bd2a4eb641a5c8531758ff7c.png.drv':
         specified: sha256-4T0j2ctHmgWOSCmFG2PZCLJS57nIa5MxmJBpMYzy9FI=
            got:    sha256-XUmuqhnNv7mZ3Gb4A0HLSlfiJd5xbCExVsw3hmXHeVE=

```
