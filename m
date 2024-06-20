From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: 2024.1 -> 2024.2
Date: Thu, 20 Jun 2024 23:43:21 +0000
Message-ID: <321313.c2181732424@nixpkgs.nixlore.dev>
In-Reply-To: <321313@nixpkgs.nixlore.dev>
References: <321313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321313#issuecomment-2181732424
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 321313"
no oauth token found for github.com
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/321313/head:refs/nixpkgs-review/1
remote: Enumerating objects: 733, done.
remote: Counting objects: 100% (632/632), done.
remote: Compressing objects: 100% (216/216), done.
remote: Total 733 (delta 459), reused 520 (delta 394), pack-reused 101
Receiving objects: 100% (733/733), 881.51 KiB | 8.56 MiB/s, done.
Resolving deltas: 100% (464/464), completed with 158 local objects.
From https://github.com/NixOS/nixpkgs
   b88916bce551..7963fbe33a67  master                -> refs/nixpkgs-review/0
 + d6bd8c71dfbf...878a7de7208b refs/pull/321313/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/tom/.cache/nixpkgs-review/pr-321313/nixpkgs 7963fbe33a67d4bba1e3918a79809e1e4e0c87b0
Preparing worktree (detached HEAD 7963fbe33a67)
Updating files: 100% (41747/41747), done.
HEAD is now at 7963fbe33a67 Merge pull request #319650 from dbalan/pgcli-4.1.0
$ git merge --no-commit --no-ff 878a7de7208b5a0fb65caa805ec72074ce017804
Automatic merge went well; stopped before committing as requested
$ nix build --file /nix/store/syv1ii9da1z6v5kpfs0xzsjqr676xa7f-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/tom/.cache/nixpkgs-review/pr-321313/nixpkgs nixpkgs-overlays=/run/user/1000/tmpat6_ngd9 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/tom/.cache/nixpkgs-review/pr-321313/nixpkgs --argstr nixpkgs-config-path /run/user/1000/tmpy40loz3x.nix --argstr attrs-path /home/tom/.cache/nixpkgs-review/pr-321313/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/321313

24 packages built:
alfred batctl linuxKernel.packages.linux_4_19.batman_adv linuxPackages_4_19_hardened.batman_adv linuxKernel.packages.linux_5_10.batman_adv linuxPackages_5_10_hardened.batman_adv linuxKernel.packages.linux_5_15.batman_adv linuxPackages_5_15_hardened.batman_adv linuxKernel.packages.linux_5_4.batman_adv linuxPackages_5_4_hardened.batman_adv linuxKernel.packages.linux_6_1.batman_adv linuxPackages_6_1_hardened.batman_adv linuxPackages.batman_adv linuxPackages_hardened.batman_adv linuxKernel.packages.linux_6_8.batman_adv linuxPackages_6_8_hardened.batman_adv linuxPackages_latest.batman_adv linuxPackages_6_9_hardened.batman_adv linuxPackages_latest-libre.batman_adv linuxPackages-libre.batman_adv linuxPackages_lqx.batman_adv linuxPackages_xanmod.batman_adv linuxPackages_xanmod_latest.batman_adv linuxPackages_zen.batman_adv

$ /nix/store/8dpaxq5g2m4d4lqynsbiiwihdix67g9w-nix-2.18.2/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/tom/.cache/nixpkgs-review/pr-321313/nixpkgs --argstr nixpkgs-config-path /run/user/1000/tmpy40loz3x.nix --argstr attrs-path /home/tom/.cache/nixpkgs-review/pr-321313/attrs.nix --nix-path nixpkgs=/home/tom/.cache/nixpkgs-review/pr-321313/nixpkgs nixpkgs-overlays=/run/user/1000/tmpat6_ngd9 /nix/store/syv1ii9da1z6v5kpfs0xzsjqr676xa7f-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
```
