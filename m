From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.deprecat: remove, python313Packages.ciscoconfparse: remove, python313Packages.ciscoconfparse2: init at 0.8.6
Date: Sat, 08 Mar 2025 16:21:05 +0000
Message-ID: <388215.c2708377842@nixpkgs.nixlore.dev>
In-Reply-To: <388215@nixpkgs.nixlore.dev>
References: <388215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388215#issuecomment-2708377842
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 388215`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/13739336612

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-388215-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/kjbf0pq608c1q872kknamaadpzxkhaxc-python3.12-ciscoconfparse2-0.8.6 \
  /nix/store/xlc3n20l2g52y1z7iq8z6fvwcj8wkvzw-python3.12-ciscoconfparse2-0.8.6-dist \
  /nix/store/k4fg3pwn74x0bkj7f5a701wrvqwqqhp7-python3.12-hier-config-3.2.2 \
  /nix/store/d7w6rvkdkh03ixk6jg2zfrbz25n46s2l-python3.12-hier-config-3.2.2-dist \
  /nix/store/mbywm7wdhcv3n604blzm9jv6fhzgnlq2-python3.12-scrypt-0.8.27 \
  /nix/store/gk2qin721gpigw397d5by4ip5xi0zgsc-python3.12-scrypt-0.8.27-dist \
  /nix/store/hlskvhcprl8g86rsf71pb77pqwr93krz-python3.13-ciscoconfparse2-0.8.6 \
  /nix/store/xjw0bmk1p1mn2xvd80kh6wgvzinz4hjv-python3.13-ciscoconfparse2-0.8.6-dist \
  /nix/store/gb64345nx03bi9yr681j0mf0vsmnlvr4-python3.13-hier-config-3.2.2 \
  /nix/store/74gb0qrwbd9kjgbg9ippg30c73m09pix-python3.13-hier-config-3.2.2-dist \
  /nix/store/8h2zd4ry7b8abvdn0hv3qq5i2ws0zji6-python3.13-scrypt-0.8.27 \
  /nix/store/x4f10b5ag7cz53034054d5vw4b2jf189-python3.13-scrypt-0.8.27-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-388215-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/dix44r7bjla4n8ymbmqh5mrcz2ppg8w5-python3.12-ciscoconfparse2-0.8.6 \
  /nix/store/ayymni1r4709vz3dddb63j3985j9xv0r-python3.12-ciscoconfparse2-0.8.6-dist \
  /nix/store/rbmkaqpvz2paq953xsngaiq204xxnh7d-python3.12-hier-config-3.2.2 \
  /nix/store/fsibay1v4hvv1aqg4vcd8sqy32wb57qz-python3.12-hier-config-3.2.2-dist \
  /nix/store/4n1058xyaipwir5z7n0y7wxln22z97h2-python3.12-scrypt-0.8.27 \
  /nix/store/7pn0c7ynli5q845ps1qa18rhmyzlidxr-python3.12-scrypt-0.8.27-dist \
  /nix/store/lpgfbzg3ndrhkqafsj551wvb4m0x3axz-python3.13-ciscoconfparse2-0.8.6 \
  /nix/store/mlb64g11bv4m1k804jniflvgj179bphs-python3.13-ciscoconfparse2-0.8.6-dist \
  /nix/store/ds1jnq4na8vnk8gi5v0xy636gz6hz9p1-python3.13-hier-config-3.2.2 \
  /nix/store/h0a981zxh7h8ivxyx9shdkgmq0vmq5ha-python3.13-hier-config-3.2.2-dist \
  /nix/store/wxmrqn1sn7ji2lrjd3kfap2s8rpp5w0z-python3.13-scrypt-0.8.27 \
  /nix/store/0j266bpqv9g83yhkv2dwn57plrwz8rj8-python3.13-scrypt-0.8.27-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-388215-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/bxw7smp4cm1hgkb9i58szlcb2vxvw4g5-python3.12-ciscoconfparse2-0.8.6 \
  /nix/store/9vgk2rvlkzgsyf0pbm51pgz5m9xsfjmy-python3.12-ciscoconfparse2-0.8.6-dist \
  /nix/store/l7anqwsc7b1y2wc3z5m5vki412h1ldm1-python3.12-hier-config-3.2.2 \
  /nix/store/7z89s04rn50fkz0ja62yqsjjj9rambkz-python3.12-hier-config-3.2.2-dist \
  /nix/store/xjhyzf6dzq2ram2nn811jpznv8b0a10f-python3.12-scrypt-0.8.27 \
  /nix/store/rc8fs2zcbki3f50gcpmingmmdwvrw691-python3.12-scrypt-0.8.27-dist \
  /nix/store/9nkscssr8bkgg5fljnf2vbg6mvg2df48-python3.13-ciscoconfparse2-0.8.6 \
  /nix/store/xhlfl088frznf0yyd2hvhkkz4mn3avrj-python3.13-ciscoconfparse2-0.8.6-dist \
  /nix/store/iism5vxkblb1m79xqq5ppaw0sq27g1xr-python3.13-hier-config-3.2.2 \
  /nix/store/r6lnsqh8l86jl4d7gvfdlyzlbb06farf-python3.13-hier-config-3.2.2-dist \
  /nix/store/ry6aq2s2adlsnx5hvv19n437nfd69hx3-python3.13-scrypt-0.8.27 \
  /nix/store/0877cr7v2cim92c5929g137pa3m6c95m-python3.13-scrypt-0.8.27-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-388215-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4n02rigzzkakcisnx8qhx0is0x2zifgv-python3.12-ciscoconfparse2-0.8.6 \
  /nix/store/8gv0n3a43v0kfi4kxpwk9q9szjb4mlqc-python3.12-ciscoconfparse2-0.8.6-dist \
  /nix/store/8m6j85s9hlvwmpnys2py0xa9rz7fdzvm-python3.12-hier-config-3.2.2 \
  /nix/store/kmp1pbylg3j5h3bs6w9nqpa2q1khrnix-python3.12-hier-config-3.2.2-dist \
  /nix/store/74v6hp9w9hr75karzj0zw1c1h9x6gjz3-python3.12-scrypt-0.8.27 \
  /nix/store/lqnxbh464jdjik1sfnp7wrh6mq84kr98-python3.12-scrypt-0.8.27-dist \
  /nix/store/m0skgn0q12nwp6wky8cfvh2qszjnw3in-python3.13-ciscoconfparse2-0.8.6 \
  /nix/store/qsygwy82fm6bwznf3dm40a778j8a9xhr-python3.13-ciscoconfparse2-0.8.6-dist \
  /nix/store/w1ib0yq9s1qix2552bfs7p08rydfp8n9-python3.13-hier-config-3.2.2 \
  /nix/store/0gibsraqdky5cnm46ah243b19x7y3aq0-python3.13-hier-config-3.2.2-dist \
  /nix/store/qwcpac4j0zbxq4pzwjil7slivyiihlyb-python3.13-scrypt-0.8.27 \
  /nix/store/j3ah0x8dvhl9qmzq2n1bgpcffcv6qbvh-python3.13-scrypt-0.8.27-dist
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.ciscoconfparse2
- python312Packages.ciscoconfparse2.dist
- python312Packages.hier-config
- python312Packages.hier-config.dist
- python312Packages.scrypt
- python312Packages.scrypt.dist
- python313Packages.ciscoconfparse2
- python313Packages.ciscoconfparse2.dist
- python313Packages.hier-config
- python313Packages.hier-config.dist
- python313Packages.scrypt
- python313Packages.scrypt.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.ciscoconfparse2
- python312Packages.ciscoconfparse2.dist
- python312Packages.hier-config
- python312Packages.hier-config.dist
- python312Packages.scrypt
- python312Packages.scrypt.dist
- python313Packages.ciscoconfparse2
- python313Packages.ciscoconfparse2.dist
- python313Packages.hier-config
- python313Packages.hier-config.dist
- python313Packages.scrypt
- python313Packages.scrypt.dist

---
### `x86_64-darwin`

  :white_check_mark: 12 packages built:

- python312Packages.ciscoconfparse2
- python312Packages.ciscoconfparse2.dist
- python312Packages.hier-config
- python312Packages.hier-config.dist
- python312Packages.scrypt
- python312Packages.scrypt.dist
- python313Packages.ciscoconfparse2
- python313Packages.ciscoconfparse2.dist
- python313Packages.hier-config
- python313Packages.hier-config.dist
- python313Packages.scrypt
- python313Packages.scrypt.dist

---
### `aarch64-darwin`

  :white_check_mark: 12 packages built:

- python312Packages.ciscoconfparse2
- python312Packages.ciscoconfparse2.dist
- python312Packages.hier-config
- python312Packages.hier-config.dist
- python312Packages.scrypt
- python312Packages.scrypt.dist
- python313Packages.ciscoconfparse2
- python313Packages.ciscoconfparse2.dist
- python313Packages.hier-config
- python313Packages.hier-config.dist
- python313Packages.scrypt
- python313Packages.scrypt.dist
