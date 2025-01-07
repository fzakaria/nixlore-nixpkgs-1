From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: 3.5.1 -> 3.5.4, 3.4.3 -> 3.4.4
Date: Tue, 07 Jan 2025 04:18:17 +0000
Message-ID: <371340.c2574360925@nixpkgs.nixlore.dev>
In-Reply-To: <371340@nixpkgs.nixlore.dev>
References: <371340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371340#issuecomment-2574360925
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/illustris/.cache/nixpkgs-review/rev-327ecdcdbe09bbd589ab86da3dc3e1a5f7e6f994/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2013162-0/tmps6wvlt9y -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
10 packages updated:
hadoop hadoop hadoop pig python3.12-dask-yarn python3.12-skein python3.13-dask-yarn python3.13-skein spark_3_4 (3.4.3 → 3.4.4) spark (3.5.1 → 3.5.4)


$ nix build --file /nix/store/fljl402absl1lsyqd9w6cslvcxa7xs0z-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/rev-327ecdcdbe09bbd589ab86da3dc3e1a5f7e6f994/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2013162-0/tmps6wvlt9y' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/rev-327ecdcdbe09bbd589ab86da3dc3e1a5f7e6f994/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-2013162-0/tmph4zq_mqt.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/rev-327ecdcdbe09bbd589ab86da3dc3e1a5f7e6f994/attrs.nix
--------- Report for 'x86_64-linux' ---------
14 packages built:
hadoop hadoop2 hadoop_3_3 pig python312Packages.dask-yarn python312Packages.dask-yarn.dist python312Packages.skein python312Packages.skein.dist python313Packages.dask-yarn python313Packages.dask-yarn.dist python313Packages.skein python313Packages.skein.dist spark spark_3_4
```
```
[nix-shell:~/.cache/nixpkgs-review/rev-327ecdcdbe09bbd589ab86da3dc3e1a5f7e6f994]$ nix build ./nixpkgs#spark.passthru.tests.sparkCluster
warning: Git tree '/home/illustris/.cache/nixpkgs-review/rev-327ecdcdbe09bbd589ab86da3dc3e1a5f7e6f994/nixpkgs' is dirty

[nix-shell:~/.cache/nixpkgs-review/rev-327ecdcdbe09bbd589ab86da3dc3e1a5f7e6f994]$ nix build ./nixpkgs#spark_3_4.passthru.tests.sparkCluster
warning: Git tree '/home/illustris/.cache/nixpkgs-review/rev-327ecdcdbe09bbd589ab86da3dc3e1a5f7e6f994/nixpkgs' is dirty
```
```
