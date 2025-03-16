From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: 3.5.4 -> 3.5.5
Date: Sun, 16 Mar 2025 14:12:03 +0000
Message-ID: <390389.c2727462070@nixpkgs.nixlore.dev>
In-Reply-To: <390389@nixpkgs.nixlore.dev>
References: <390389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390389#issuecomment-2727462070
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--------- Impacted packages on 'x86_64-linux' ---------
10 packages updated:
hadoop hadoop hadoop pig python3.12-dask-yarn python3.12-skein python3.13-dask-yarn python3.13-skein spark spark (3.5.4 → 3.5.5)


$ nix build --file /nix/store/qmwhvwkihb10wm18j0z3lx4pn4q3lccz-nixpkgs-review-3.1.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-390389/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1297529-0/tmp8hgqhao2' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-390389/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1297529-0/tmpms_n2wk2.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-390389/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/390389

--------- Report for 'x86_64-linux' ---------
14 packages built:
hadoop hadoop2 hadoop_3_3 pig python312Packages.dask-yarn python312Packages.dask-yarn.dist python312Packages.skein python312Packages.skein.dist python313Packages.dask-yarn python313Packages.dask-yarn.dist python313Packages.skein python313Packages.skein.dist spark spark_3_4
```
