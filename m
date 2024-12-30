From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: remove unnecessary libpromhttp dependency, fix build
Date: Mon, 30 Dec 2024 03:12:41 +0000
Message-ID: <369142.r2525124829@nixpkgs.nixlore.dev>
In-Reply-To: <369142@nixpkgs.nixlore.dev>
References: <369142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369142#pullrequestreview-2525124829
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-369142-1/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3414400-0/tmpuvfpd4le -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
coturn


$ nix build --file /nix/store/fljl402absl1lsyqd9w6cslvcxa7xs0z-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-369142-1/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3414400-0/tmpuvfpd4le' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-369142-1/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-3414400-0/tmpoy046zt3.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-369142-1/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/369142

--------- Report for 'x86_64-linux' ---------
1 package built:
coturn
```

Reviewed-by: illustris <illustris@users.noreply.github.com>
