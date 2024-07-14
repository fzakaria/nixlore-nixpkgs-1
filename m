From: "ShadowTux" <ShadowTux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yle-dl: 20240130 -> 20240706
Date: Sun, 14 Jul 2024 20:59:50 +0000
Message-ID: <327198.c2227481006@nixpkgs.nixlore.dev>
In-Reply-To: <327198@nixpkgs.nixlore.dev>
References: <327198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327198#issuecomment-2227481006
X-GitHub-Login: ShadowTux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Builds successfully with nixpkgs-review

### Ran command `nixpkgs-review pr 327198` with the output:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/327198/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 7 (delta 2), reused 5 (delta 2), pack-reused 0
Unpacking objects: 100% (7/7), 30.07 KiB | 832.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]                master                -> refs/nixpkgs-review/0
 * [new ref]                   refs/pull/327198/head -> refs/nixpkgs-review/1
$ git worktree add /home/username/.cache/nixpkgs-review/pr-327198-1/nixpkgs 476b450df82e06afd7de6d9eee622ebe435f1421
Preparing worktree (detached HEAD 476b450df82e)
Updating files: 100% (42280/42280), done.
HEAD is now at 476b450df82e Merge pull request #272380 from chayleaf/gradle2
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/username/.cache/nixpkgs-review/pr-327198-1/nixpkgs nixpkgs-overlays=/tmp/tmptzyfnxvn -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 1ef35e5a732e80dda7836b27ae8b6d447b4a08bc
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/username/.cache/nixpkgs-review/pr-327198-1/nixpkgs nixpkgs-overlays=/tmp/tmptzyfnxvn -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
yle-dl (20240130 → 20240706)

$ nix build --file /nix/store/25z8rbql1lcchxkvcz7bi77fq0ah4xqd-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/username/.cache/nixpkgs-review/pr-327198-1/nixpkgs nixpkgs-overlays=/tmp/tmptzyfnxvn --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/username/.cache/nixpkgs-review/pr-327198-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpq8d1r3bw.nix --argstr attrs-path /home/username/.cache/nixpkgs-review/pr-327198-1/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/327198

2 packages built:
yle-dl yle-dl.dist

$ /nix/store/iss03l7rssrjy43ghfhr06x4pdfii1bh-nix-2.18.4/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/username/.cache/nixpkgs-review/pr-327198-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpq8d1r3bw.nix --argstr attrs-path /home/username/.cache/nixpkgs-review/pr-327198-1/attrs.nix --nix-path nixpkgs=/home/username/.cache/nixpkgs-review/pr-327198-1/nixpkgs nixpkgs-overlays=/tmp/tmptzyfnxvn /nix/store/25z8rbql1lcchxkvcz7bi77fq0ah4xqd-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix

```
```
[nix-shell:~/.cache/nixpkgs-review/pr-327198-1]$ yle-dl version
yle-dl 20240706: Download media files from Yle Areena and Elävä Arkisto
Copyright (C) 2009-2024 Antti Ajanki <antti.ajanki@iki.fi>, license: GPLv3

ERROR: Unsupported URL version.
ERROR: If you think yle-dl should support this page, open a bug report at https://github.com/aajanki/yle-dl/issues
```
Bottom error is typical for the software.
