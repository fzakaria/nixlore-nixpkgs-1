From: "purpole" <purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sccmhunter: 1.0.6-unstable-2024-10-30 -> 1.0.8
Date: Wed, 12 Mar 2025 18:01:16 +0000
Message-ID: <389297.c2718690548@nixpkgs.nixlore.dev>
In-Reply-To: <389297@nixpkgs.nixlore.dev>
References: <389297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389297#issuecomment-2718690548
X-GitHub-Login: purpole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 389297"`:

```
[david@nixos:~/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 389297"
...
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
sccmhunter (1.0.6-unstable-2024-11-07 → 1.0.8)

$ nix build --file /nix/store/qmwhvwkihb10wm18j0z3lx4pn4q3lccz-nixpkgs-review-3.1.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/david/.cache/nixpkgs-review/pr-389297/nixpkgs nixpkgs-overlays=/tmp/nix-shell-14778-0/tmpg76i5tga' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/david/.cache/nixpkgs-review/pr-389297/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-14778-0/tmps7rsvkzx.nix --argstr attrs-path /home/david/.cache/nixpkgs-review/pr-389297/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/389297

--------- Report for 'x86_64-linux' ---------
2 packages built:
sccmhunter sccmhunter.dist


$ /nix/store/xxh7mivp64xmzyw5wir2c2xbhy6cjzjd-nix-2.24.12/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/david/.cache/nixpkgs-review/pr-389297/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-14778-0/tmps7rsvkzx.nix --argstr attrs-path /home/david/.cache/nixpkgs-review/pr-389297/attrs.nix --nix-path 'nixpkgs=/home/david/.cache/nixpkgs-review/pr-389297/nixpkgs nixpkgs-overlays=/tmp/nix-shell-14778-0/tmpg76i5tga' /nix/store/qmwhvwkihb10wm18j0z3lx4pn4q3lccz-nixpkgs-review-3.1.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix

```
