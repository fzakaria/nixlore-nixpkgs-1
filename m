From: "rmgpinto" <rmgpinto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenv: init 1.2.0
Date: Thu, 21 Mar 2024 15:06:23 +0000
Message-ID: <297642.c2012549087@nixpkgs.nixlore.dev>
In-Reply-To: <297642@nixpkgs.nixlore.dev>
References: <297642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297642#issuecomment-2012549087
X-GitHub-Login: rmgpinto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 297642"
git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/297642/head:refs/nixpkgs-review/1
remote: Enumerating objects: 20, done.
remote: Counting objects: 100% (18/18), done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 10 (delta 8), reused 1 (delta 0), pack-reused 0
Unpacking objects: 100% (10/10), 1.58 KiB | 40.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   26e86978b292..70d328603e3b  master     -> refs/nixpkgs-review/0
$ git worktree add /root/.cache/nixpkgs-review/pr-297642/nixpkgs 70d328603e3bc24912137f13a9735abdba51e1ad
Preparing worktree (detached HEAD 70d328603e3b)
Updating files: 100% (40533/40533), done.
HEAD is now at 70d328603e3b Merge pull request #297291 from SuperSandro2000/java-misc
$ git merge --no-commit --no-ff cc64831dde608765565ee16f1f3ff57027f473b1
Auto-merging maintainers/maintainer-list.nix
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/root/.cache/nixpkgs-review/pr-297642/nixpkgs nixpkgs-overlays=/tmp/tmp4up2jr12 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /root/.cache/nixpkgs-review/pr-297642/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/297642

1 package built:
tenv

$ /nix/store/q39yy2mj7icx3ai74w687x9q9y48rl7c-nix-2.18.1/bin/nix-shell /root/.cache/nixpkgs-review/pr-297642/shell.nix --nix-path nixpkgs=/root/.cache/nixpkgs-review/pr-297642/nixpkgs nixpkgs-overlays=/tmp/tmp4up2jr12
this path will be fetched (1.06 MiB download, 8.75 MiB unpacked):
  /nix/store/hdhjy5g75mrr6v0pwlmlznnqjhi0dlrm-bash-interactive-5.2p26
copying path '/nix/store/hdhjy5g75mrr6v0pwlmlznnqjhi0dlrm-bash-interactive-5.2p26' from 'https://cache.nixos.org'...
```
