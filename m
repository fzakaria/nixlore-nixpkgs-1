From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] losslesscut-bin: 3.58.0 -> 3.61.1
Date: Tue, 11 Jun 2024 07:28:16 +0000
Message-ID: <317795.c2159991829@nixpkgs.nixlore.dev>
In-Reply-To: <317795@nixpkgs.nixlore.dev>
References: <317795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317795#issuecomment-2159991829
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee 
```nix
nixpkgs on  master  took ~1m16s 
~ nix run --extra-experimental-features "nix-command flakes" github:NixOS/nixpkgs/nixos-unstable#nixpkgs-review pr 317795
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/317795/head:refs/nixpkgs-review/1
$ git worktree add /home/user/.cache/nixpkgs-review/pr-317795-1/nixpkgs f7207adcc68d9cafa29e3cd252a18743ae512c6a
Preparing worktree (detached HEAD f7207adcc68d)
Updating files: 100% (41566/41566), done.
HEAD is now at f7207adcc68d Merge pull request #318858 from r-ryantm/auto-update/seaweedfs
$ git merge --no-commit --no-ff 56e05f27a3a9da27f74a03e0c7a5907f53c14d14
Auto-merging pkgs/applications/video/losslesscut-bin/default.nix
Automatic merge went well; stopped before committing as requested
$ nix build --file /nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/user/.cache/nixpkgs-review/pr-317795-1/nixpkgs nixpkgs-overlays=/tmp/tmp2ygzy6eo --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/user/.cache/nixpkgs-review/pr-317795-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpzrfrw9aw.nix --argstr attrs-path /home/user/.cache/nixpkgs-review/pr-317795-1/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/317795

1 package built:
losslesscut-bin

$ /nix/store/fwrdsdlpqfhm6p4z9dk19vniw14mmq3s-nix-2.18.2/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/user/.cache/nixpkgs-review/pr-317795-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpzrfrw9aw.nix --argstr attrs-path /home/user/.cache/nixpkgs-review/pr-317795-1/attrs.nix --nix-path nixpkgs=/home/user/.cache/nixpkgs-review/pr-317795-1/nixpkgs nixpkgs-overlays=/tmp/tmp2ygzy6eo /nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
```

```nix
[nix-shell:~/.cache/nixpkgs-review/pr-317795]$ whereis losslesscut
losslesscut: /nix/store/89lg3jdsah9dh17d40fhgjizgnsj9fns-losslesscut-3.61.1/bin/losslesscut
```
