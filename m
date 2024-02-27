From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.2 -> 1.0.0-beta.3
Date: Tue, 27 Feb 2024 06:55:52 +0000
Message-ID: <291335.r1902662183@nixpkgs.nixlore.dev>
In-Reply-To: <291335@nixpkgs.nixlore.dev>
References: <291335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291335#pullrequestreview-1902662183
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Successful nixpkgs-review run
```console
$ nix run nixpkgs#nixpkgs-review -- pr 291335
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/291335/head:refs/nixpkgs-review/1
remote: Enumerating objects: 27, done.
remote: Counting objects: 100% (19/19), done.
remote: Compressing objects: 100% (8/8), done.
remote: Total 27 (delta 13), reused 11 (delta 11), pack-reused 8
Unpacking objects: 100% (27/27), 288.49 KiB | 2.72 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   c8208f98aba6..da3cc41b1f86  master                -> refs/nixpkgs-review/0
 * [new ref]                   refs/pull/291335/head -> refs/nixpkgs-review/1
$ git worktree add /home/jalil/.cache/nixpkgs-review/pr-291335/nixpkgs da3cc41b1f866abd6255336deed1082655e3aa9d
Preparing worktree (detached HEAD da3cc41b1f86)
Updating files: 100% (39701/39701), done.
HEAD is now at da3cc41b1f86 Merge pull request #291695 from r-ryantm/auto-update/wxformbuilder
$ git merge --no-commit --no-ff 503df1ef98e71271b3df2c6f4096573cef7490bd
Auto-merging nixos/doc/manual/release-notes/rl-2405.section.md
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/jalil/.cache/nixpkgs-review/pr-291335/nixpkgs nixpkgs-overlays=/tmp/tmp4zmo6h2r --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/jalil/.cache/nixpkgs-review/pr-291335/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/291335

2 packages blacklisted:
nixos-install-tools tests.nixos-functions.nixos-test

2 packages built:
himalaya vimPlugins.himalaya-vim

$ /nix/store/nzkd2mf4792r7aia5fw3f7libpk2rxyj-nix-2.18.1/bin/nix-shell /home/jalil/.cache/nixpkgs-review/pr-291335/shell.nix --nix-path nixpkgs=/home/jalil/.cache/nixpkgs-review/pr-291335/nixpkgs nixpkgs-overlays=/tmp/tmp4zmo6h2r
```

Reviewed-by: jalil-salame <jalil-salame@users.noreply.github.com>
