From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: add findcrypt extension
Date: Sat, 21 Sep 2024 18:31:06 +0000
Message-ID: <343256.c2365279790@nixpkgs.nixlore.dev>
In-Reply-To: <343256@nixpkgs.nixlore.dev>
References: <343256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343256#issuecomment-2365279790
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, not really.
```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 343256"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/343256/head:refs/nixpkgs-review/1
$ git worktree add /home/bonus/.cache/nixpkgs-review/pr-343256-1/nixpkgs 9a0f009815f30d0753f1e4dda4274bcb70f255ad
Preparing worktree (detached HEAD 9a0f009815f3)
Updating files: 100% (43351/43351), done.
HEAD is now at 9a0f009815f3 ibus-engines.mozc-ut: init at 2.30.5544.102 (#314248)
$ git merge --no-commit --no-ff 4bbf4b95431fde921db405ad7f7bd4a71b563a51
Auto-merging maintainers/maintainer-list.nix
Automatic merge went well; stopped before committing as requested
$ nix build --file /nix/store/kz30bnfvzwl476hwq5fgbyfalm2ynhi1-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/bonus/.cache/nixpkgs-review/pr-343256-1/nixpkgs nixpkgs-overlays=/tmp/tmp7iw3by83 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/bonus/.cache/nixpkgs-review/pr-343256-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmptxd_b6ul.nix --argstr attrs-path /home/bonus/.cache/nixpkgs-review/pr-343256-1/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/343256

1 package built:
ghidra-extensions.findcrypt

$ /nix/store/5q78686d7y90zlfb9jj03q8wgj36im4g-nix-2.18.5/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/bonus/.cache/nixpkgs-review/pr-343256-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmptxd_b6ul.nix --argstr attrs-path /home/bonus/.cache/nixpkgs-review/pr-343256-1/attrs.nix --nix-path nixpkgs=/home/bonus/.cache/nixpkgs-review/pr-343256-1/nixpkgs nixpkgs-overlays=/tmp/tmp7iw3by83 /nix/store/kz30bnfvzwl476hwq5fgbyfalm2ynhi1-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
```
