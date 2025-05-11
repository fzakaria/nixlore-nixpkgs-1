From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: 3.5.4 -> 3.5.5
Date: Sun, 11 May 2025 09:50:41 +0000
Message-ID: <406120.c2869661358@nixpkgs.nixlore.dev>
In-Reply-To: <406120@nixpkgs.nixlore.dev>
References: <406120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406120#issuecomment-2869661358
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-406120/nixpkgs nixpkgs-overlays=/tmp/nix-shell-4043352-0/tmp7c_irnhk -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
10 packages updated:
hadoop hadoop hadoop pig python3.12-dask-yarn python3.12-skein python3.13-dask-yarn python3.13-skein spark spark (3.5.4 → 3.5.5)


$ nix build --file /nix/store/dzdn42svsbjmkc1ydm5xjn2gbc5zy7r1-nixpkgs-review-3.2.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-406120/nixpkgs nixpkgs-overlays=/tmp/nix-shell-4043352-0/tmp7c_irnhk' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-406120/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-4043352-0/tmp0dd5222e.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-406120/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/406120

--------- Report for 'x86_64-linux' ---------
14 packages built:
hadoop hadoop2 hadoop_3_3 pig python312Packages.dask-yarn python312Packages.dask-yarn.dist python312Packages.skein python312Packages.skein.dist python313Packages.dask-yarn python313Packages.dask-yarn.dist python313Packages.skein python313Packages.skein.dist spark spark_3_4
```
