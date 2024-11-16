From: "RaySlash" <RaySlash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hid-tmff2: 0.81 -> 0.82
Date: Sat, 16 Nov 2024 06:28:26 +0000
Message-ID: <356375.c2480449017@nixpkgs.nixlore.dev>
In-Reply-To: <356375@nixpkgs.nixlore.dev>
References: <356375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356375#issuecomment-2480449017
X-GitHub-Login: RaySlash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 356375"

$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/356375/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 + 82b773c54566...3e7fb9550277 refs/pull/356375/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/smj/.cache/nixpkgs-review/pr-356375/nixpkgs e23fa8bc2cea99307451412b8dbe6cb432326d73
Preparing worktree (detached HEAD e23fa8bc2cea)
Updating files: 100% (44285/44285), done.
HEAD is now at e23fa8bc2cea thunderbird-bin: 128.4.0esr -> 128.4.3esr [High security fix] (#356331)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/smj/.cache/nixpkgs-review/pr-356375/nixpkgs nixpkgs-overlays=/tmp/tmpak5l6uup -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 3e7fb9550277f97b4113e10718da2078b39baeed
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/smj/.cache/nixpkgs-review/pr-356375/nixpkgs nixpkgs-overlays=/tmp/tmpak5l6uup -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
20 packages updated:
linuxKernel.packages.linux_5_15.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_5_4.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_xanmod.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_6_11.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_6_11_hardened.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_5_10_hardened.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_latest_libre.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_lqx.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_6_6_hardened.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_hardened.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_xanmod_latest.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_5_4_hardened.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_6_1_hardened.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_xanmod_stable.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_6_1.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_libre.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_5_15_hardened.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_5_10.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_6_6.hid-tmff2 (0.81 → 0.82) linuxKernel.packages.linux_zen.hid-tmff2 (0.81 → 0.82)

$ nix build --file /nix/store/88qfwfcy14r5gha7ysb8534dydp3xilb-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/smj/.cache/nixpkgs-review/pr-356375/nixpkgs nixpkgs-overlays=/tmp/tmpak5l6uup --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/smj/.cache/nixpkgs-review/pr-356375/nixpkgs --argstr nixpkgs-config-path /tmp/tmpvbnox7zz.nix --argstr attrs-path /home/smj/.cache/nixpkgs-review/pr-356375/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/356375

1 package marked as broken and skipped:
linuxKernel.packages.linux_5_4_hardened.hid-tmff2

17 packages built:
linuxKernel.packages.linux_5_10.hid-tmff2 linuxKernel.packages.linux_5_10_hardened.hid-tmff2 linuxKernel.packages.linux_5_15.hid-tmff2 linuxKernel.packages.linux_5_15_hardened.hid-tmff2 linuxKernel.packages.linux_5_4.hid-tmff2 linuxKernel.packages.linux_6_1.hid-tmff2 linuxKernel.packages.linux_6_11.hid-tmff2 linuxKernel.packages.linux_6_11_hardened.hid-tmff2 linuxKernel.packages.linux_6_1_hardened.hid-tmff2 linuxKernel.packages.linux_6_6.hid-tmff2 linuxKernel.packages.linux_hardened.hid-tmff2 linuxKernel.packages.linux_latest_libre.hid-tmff2 linuxKernel.packages.linux_libre.hid-tmff2 linuxKernel.packages.linux_lqx.hid-tmff2 linuxKernel.packages.linux_xanmod.hid-tmff2 linuxKernel.packages.linux_xanmod_latest.hid-tmff2 linuxKernel.packages.linux_zen.hid-tmff2
```
