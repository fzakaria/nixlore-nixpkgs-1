From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.21.2 -> 0.21.3, fix broken build
Date: Tue, 31 Dec 2024 02:24:33 +0000
Message-ID: <369546.c2566078793@nixpkgs.nixlore.dev>
In-Reply-To: <369546@nixpkgs.nixlore.dev>
References: <369546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369546#issuecomment-2566078793
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-369546/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3897108-0/tmpchv83_3_ -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
bpftrace (0.21.2 → 0.21.3)


$ nix build --file /nix/store/fljl402absl1lsyqd9w6cslvcxa7xs0z-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-369546/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3897108-0/tmpchv83_3_' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr
nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-369546/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-3897108-0/tmp96znl8xj.nix --argstr attrs-path
/home/illustris/.cache/nixpkgs-review/pr-369546/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/369546

--------- Report for 'x86_64-linux' ---------
2 packages built:
bpftrace bpftrace.man


$ /nix/store/nmpx2d5vlypzbc62rzcbplyaygxq6kk6-nix-2.24.10/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-369546/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-3897108-0/tmp96znl8xj.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-369546/attrs.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-369546/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3897108-0/tmpchv83_3_' /nix/store/fljl402absl1lsyqd9w6cslvcxa7xs0z-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
```
Nixos test also passes.
