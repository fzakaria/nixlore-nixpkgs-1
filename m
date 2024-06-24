From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hbase: version upgrades
Date: Mon, 24 Jun 2024 13:40:22 +0000
Message-ID: <322173.c2186611305@nixpkgs.nixlore.dev>
In-Reply-To: <322173@nixpkgs.nixlore.dev>
References: <322173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322173#issuecomment-2186611305
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1 package added:
hbase_2_5 (init at 2.5.8)

3 packages updated:
hbase_2_4 (2.4.17 → 2.4.18) hbase (2.5.4 → 2.6.0) hbase3 (3.0.0-alpha-3 → 3.0.0-beta-1)

$ nix build --file /nix/store/9cn2p86xbz0na1qrvjcra3zv5hfcxjcm-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-322173/nixpkgs nixpkgs-overlays=/run/user/1000/tmpk06dwb9w --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-322173/nixpkgs --argstr nixpkgs-config-path /run/user/1000/tmpm64qtjml.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-322173/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/322173

4 packages built:
hbase hbase3 hbase_2_4 hbase_2_5
```
