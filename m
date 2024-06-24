From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: init 3.4, drop 3.2
Date: Mon, 24 Jun 2024 04:07:55 +0000
Message-ID: <322095.c2185563667@nixpkgs.nixlore.dev>
In-Reply-To: <322095@nixpkgs.nixlore.dev>
References: <322095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322095#issuecomment-2185563667
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1 package added:
hadoop_3_3 (init at 3.3.6)

8 packages updated:
hadoop (3.3.6 → 3.4.0) pig python3.11-dask-yarn python3.11-skein python3.12-dask-yarn python3.12-skein spark spark

1 package removed:
hadoop (†3.2.4)

$ nix build --file /nix/store/r1i2sh40p7aj82rpj3zdbi3zihmp34xf-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-322095/nixpkgs nixpkgs-overlays=/run/user/1000/tmpu5tf2edu --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-322095/nixpkgs --argstr nixpkgs-config-path /run/user/1000/tmpw57nwczs.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-322095/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/322095

13 packages built:
hadoop hadoop_3_3 pig python311Packages.dask-yarn python311Packages.dask-yarn.dist python311Packages.skein python311Packages.skein.dist python312Packages.dask-yarn python312Packages.dask-yarn.dist python312Packages.skein python312Packages.skein.dist spark spark_3_4
```
