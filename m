From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lambdasoup: 1.0.0 -> 1.1.0
Date: Sat, 07 Sep 2024 14:44:47 +0000
Message-ID: <336553.r2287628444@nixpkgs.nixlore.dev>
In-Reply-To: <336553@nixpkgs.nixlore.dev>
References: <336553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336553#pullrequestreview-2287628444
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ nix-review pr 336553
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/336553/head:refs/nixpkgs-review/1
remote: Enumerating objects: 53, done.
remote: Counting objects: 100% (46/46), done.
remote: Compressing objects: 100% (26/26), done.
remote: Total 53 (delta 21), reused 31 (delta 17), pack-reused 7 (from 1)
Unpacking objects: 100% (53/53), 290.07 KiB | 324.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   8ff6ad5d8582..3b1256eb8f66  master                -> refs/nixpkgs-review/0
   82bc7c57565f..ed67b10a8ccf  refs/pull/336553/head -> refs/nixpkgs-review/1
$ git worktree add /home/toastal/.cache/nixpkgs-review/pr-336553/nixpkgs 3b1256eb8f66b8da0322a10e792bdd7f1fd56e5b
Preparing worktree (detached HEAD 3b1256eb8f66)
Updating files: 100% (43101/43101), done.
HEAD is now at 3b1256eb8f66 pinit: init at 2.1.1 (#329113)
$ git merge --no-commit --no-ff ed67b10a8ccf169289548f4b70c8639226265a54
Automatic merge went well; stopped before committing as requested
$ nix build --file /nix/store/iphjzgc2kz9xsifxcgipbd0mnx4d0x9d-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/toastal/.cache/nixpkgs-review/pr-336553/nixpkgs nixpkgs-overlays=/tmp/tmpvb0me0o_' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/toastal/.cache/nixpkgs-review/pr-336553/nixpkgs --argstr nixpkgs-config-path /tmp/tmp8p544x_n.nix --argstr attrs-path /home/toastal/.cache/nixpkgs-review/pr-336553/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/336553

2 packages built:
gradescope-submit soupault

$ /nix/store/vllsv7q0mq7zmss1bsf09p6dhn649gjg-lix-2.92.0-dev-pre20240813-f9a3bf6/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/toastal/.cache/nixpkgs-review/pr-336553/nixpkgs --argstr nixpkgs-config-path /tmp/tmp8p544x_n.nix --argstr attrs-path /home/toastal/.cache/nixpkgs-review/pr-336553/attrs.nix --nix-path 'nixpkgs=/home/toastal/.cache/nixpkgs-review/pr-336553/nixpkgs nixpkgs-overlays=/tmp/tmpvb0me0o_' /nix/store/iphjzgc2kz9xsifxcgipbd0mnx4d0x9d-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
```

Reviewed-by: toastal <toastal@users.noreply.github.com>
