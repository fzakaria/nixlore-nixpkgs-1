From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.atopile: init at 0.2.69
Date: Sat, 08 Mar 2025 00:14:59 +0000
Message-ID: <387962.c2707765270@nixpkgs.nixlore.dev>
In-Reply-To: <387962@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962#issuecomment-2707765270
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 387962`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/13731259149

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-387962-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/l034asfkk0hd965bybkll5b7768md0mg-python3.12-atopile-0.2.69 \
  /nix/store/agkfwqfg16q4cfq9rk4b4pmrf3hbc5zk-python3.12-atopile-0.2.69-dist \
  /nix/store/v75b1vqsax4pzqf49k92kqnv7kz1zn83-python3.12-case-converter-1.2.0 \
  /nix/store/sbnl8lwkn9vrnv5sm19iy496p02a7mim-python3.12-case-converter-1.2.0-dist \
  /nix/store/5v743phk5j5qyr9r1kn12dy3k386nkc4-python3.12-docopt-subcommands-4.0.0-unstable-2020-01-06 \
  /nix/store/lzgd57nzmjgh4k8kzmw73241jwmbcb1g-python3.12-docopt-subcommands-4.0.0-unstable-2020-01-06-dist \
  /nix/store/lwsklah07fj12rii0i4yx2v8hbzrv7rm-python3.12-easyeda2ato-0.2.7 \
  /nix/store/n13mhamc3pd8hjb4277drf2iza804irm-python3.12-easyeda2ato-0.2.7-dist \
  /nix/store/bnfv3an1rc9cj3pp0kzf2vkv0vgcrf3k-python3.12-eseries-1.2.1-unstable-2023-12-17 \
  /nix/store/c8bxg5yi6qzb90m5fxdg4cz8wflcrscb-python3.12-eseries-1.2.1-unstable-2023-12-17-dist \
  /nix/store/khx1chcl7w8kmin2wsjz6dsz8zh9sdj9-python3.12-quart-schema-0.21.0 \
  /nix/store/i4s2zlqyzhj1qbsyx1h8b4kl0lq2425i-python3.12-quart-schema-0.21.0-dist \
  /nix/store/y1cbd4adig4msj5pam56lfra9wd093fl-python3.13-case-converter-1.2.0 \
  /nix/store/s6c0vfmzc2m0y78jnsfnq0x1hqrw4vzm-python3.13-case-converter-1.2.0-dist \
  /nix/store/rip5h0h2bmjsg6rydajh1rxnlgyy7kxw-python3.13-docopt-subcommands-4.0.0-unstable-2020-01-06 \
  /nix/store/srs5scm5hqcnjxhi7dfrj9y6hkp52zy0-python3.13-docopt-subcommands-4.0.0-unstable-2020-01-06-dist \
  /nix/store/nk8qd43hfiz693jwjhvaidmlr1927sv6-python3.13-easyeda2ato-0.2.7 \
  /nix/store/5hzksmh0vzqbh2s0capb2j4vgdgnys4y-python3.13-easyeda2ato-0.2.7-dist \
  /nix/store/vnpdmd8h4mq1p1kkjxy85gafr758ra1z-python3.13-quart-schema-0.21.0 \
  /nix/store/2n01d3ppv7y2x01c99pn82vf5nr4abf1-python3.13-quart-schema-0.21.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-387962-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/03w145wsfy6v1r27lzxpp1mkzq4sbgz8-python3.12-atopile-0.2.69 \
  /nix/store/i3jb85jf3dz8biv3cj4nxz7hk45xx7xa-python3.12-atopile-0.2.69-dist \
  /nix/store/9zvfsr5s3q03ga2a3qawjhgr9058jvqp-python3.12-case-converter-1.2.0 \
  /nix/store/lv9zvggifqwkzzqhnc5866hx5bhzj83h-python3.12-case-converter-1.2.0-dist \
  /nix/store/nkdwwqq5axk4q8i35vdr4x9n62snxysv-python3.12-docopt-subcommands-4.0.0-unstable-2020-01-06 \
  /nix/store/xlqxngp403xw2pwljqfcsl42905mabbs-python3.12-docopt-subcommands-4.0.0-unstable-2020-01-06-dist \
  /nix/store/7l46ldkpdwzrdwqxlypnvxhg1d9rdsx8-python3.12-easyeda2ato-0.2.7 \
  /nix/store/r4pffavprq5x94r92xphk0nh11zvg1bd-python3.12-easyeda2ato-0.2.7-dist \
  /nix/store/29gqs9b9la4nalclvwjsvyhfyb2blc12-python3.12-eseries-1.2.1-unstable-2023-12-17 \
  /nix/store/gyd86nw2rr60aph52p7dvqsgc8vzvh26-python3.12-eseries-1.2.1-unstable-2023-12-17-dist \
  /nix/store/kh1lcmgp0ig6786ga2vxmhv5s92awwly-python3.12-quart-schema-0.21.0 \
  /nix/store/dldcca815zbb5z2pj2i0g54jcb7dk0bf-python3.12-quart-schema-0.21.0-dist \
  /nix/store/4xl7qm6m4n8fjcplijb5flaca91ji074-python3.13-case-converter-1.2.0 \
  /nix/store/13n9338brfx32yzg42pqpq2fd45b1aly-python3.13-case-converter-1.2.0-dist \
  /nix/store/b1fc8s27cz1b8qdb6mqhc2gsp0xfz6ih-python3.13-docopt-subcommands-4.0.0-unstable-2020-01-06 \
  /nix/store/l9fkmc1yl6n7w2dbspq0c38x906zzdvq-python3.13-docopt-subcommands-4.0.0-unstable-2020-01-06-dist \
  /nix/store/z4jd8d7hg33whqrijhiz99absrxa1m7r-python3.13-easyeda2ato-0.2.7 \
  /nix/store/1svirf4kh8p7pha0kw6ff0jh8wi87nz3-python3.13-easyeda2ato-0.2.7-dist \
  /nix/store/8pwf7h4qdw4ss994h5h41jnfxwagz9ls-python3.13-quart-schema-0.21.0 \
  /nix/store/k0m9k4rc0sjpbigl0l7w2yv0zcxgdry9-python3.13-quart-schema-0.21.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-387962-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/303lhcg62ygg579zhpdhpg6pl0pap6ny-python3.12-atopile-0.2.69 \
  /nix/store/1xr77hy5fdw3dx41jjiw58qs1s8hpxzb-python3.12-atopile-0.2.69-dist \
  /nix/store/f598x1qx7xh15sy3gjggas0wq8pdah11-python3.12-case-converter-1.2.0 \
  /nix/store/f8dqpm48q16dwgxd7vhmvq4m0kynkj12-python3.12-case-converter-1.2.0-dist \
  /nix/store/8ip2ja85dmnhzj9l2xqqwcqqfds6hanf-python3.12-docopt-subcommands-4.0.0-unstable-2020-01-06 \
  /nix/store/gf8r2csa25mqgnfrdx78kg5klivdr3i7-python3.12-docopt-subcommands-4.0.0-unstable-2020-01-06-dist \
  /nix/store/j23i5513v9fm7qvqjmn6p2kl2njs1bs9-python3.12-easyeda2ato-0.2.7 \
  /nix/store/5fk3zr4mb4mc0hhlqrq5bi2k17cvkl8l-python3.12-easyeda2ato-0.2.7-dist \
  /nix/store/dk13dgn046pppzyza1g464jbwxxc8nca-python3.12-eseries-1.2.1-unstable-2023-12-17 \
  /nix/store/z05m4apv71gbx75sqy3a8nqwjsbszkg8-python3.12-eseries-1.2.1-unstable-2023-12-17-dist \
  /nix/store/fpgy1w68j5z6g6ra7a6aiw4ggdnq0lz7-python3.12-quart-schema-0.21.0 \
  /nix/store/0f19273c9rnzx4f3l684f4nl3ds513y0-python3.12-quart-schema-0.21.0-dist \
  /nix/store/2a0szk6n75xr00gnyfhlixdn8cy54zdg-python3.13-case-converter-1.2.0 \
  /nix/store/8xbwlkwqzm14cl0y933qcm4smmc7b2ml-python3.13-case-converter-1.2.0-dist \
  /nix/store/sn018mah5r5wi4lpl9ldxnwl3mk6x7i9-python3.13-docopt-subcommands-4.0.0-unstable-2020-01-06 \
  /nix/store/fy3l2fnkjagbnhyn3dpdiqplxn2r6b7f-python3.13-docopt-subcommands-4.0.0-unstable-2020-01-06-dist \
  /nix/store/la5q2nwc14ilbdqs333w95f5m1iq1j7b-python3.13-easyeda2ato-0.2.7 \
  /nix/store/1lycy16gc9rgwi1pn49c94myirkbz0l5-python3.13-easyeda2ato-0.2.7-dist \
  /nix/store/qavjxv5ig8z1ya2zppvbkj0nwhwidnh5-python3.13-quart-schema-0.21.0 \
  /nix/store/8c91iy2sbiypr6al1bq2y0yfaygpbkb4-python3.13-quart-schema-0.21.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-387962-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/db0xw3m4kzk3p4fabkkp3rjna616xlkb-python3.12-atopile-0.2.69 \
  /nix/store/bphazfxzbkiw9l2v6af99bsqycyq4rjf-python3.12-atopile-0.2.69-dist \
  /nix/store/fzpkgpgggwag2lnc0zjpw178grb7nwyq-python3.12-case-converter-1.2.0 \
  /nix/store/rpsqgczsa397srisbhl3y5xd5gxnzcys-python3.12-case-converter-1.2.0-dist \
  /nix/store/wqx8hwn84fsj8pqad7sla7xjbixag2fm-python3.12-docopt-subcommands-4.0.0-unstable-2020-01-06 \
  /nix/store/rq7swnnpymsjnx5n5qp7yzmij44m77gd-python3.12-docopt-subcommands-4.0.0-unstable-2020-01-06-dist \
  /nix/store/ajnwaw94w27b5b9qqj585ksvii455ifb-python3.12-easyeda2ato-0.2.7 \
  /nix/store/m2r9l4nj53fiicv3pqdfhwggcbgh9fzl-python3.12-easyeda2ato-0.2.7-dist \
  /nix/store/swkfc80xg3xm049w7hjzp8myayc1xni0-python3.12-eseries-1.2.1-unstable-2023-12-17 \
  /nix/store/bl4gsbjfdw6fz9rv3qfzag6f68w4ch7p-python3.12-eseries-1.2.1-unstable-2023-12-17-dist \
  /nix/store/j270s7lmw0dc4hpp08b6mya4q9fzg1v8-python3.12-quart-schema-0.21.0 \
  /nix/store/rn46dj11vxmrb1sv6163pibjplq14v2l-python3.12-quart-schema-0.21.0-dist \
  /nix/store/60hjfa14zmxh6m3y6m8lpdcs80l09bjs-python3.13-case-converter-1.2.0 \
  /nix/store/sb6mdwwkz5jfqphwg4hb1fs2w6r385qv-python3.13-case-converter-1.2.0-dist \
  /nix/store/fh5n3lm3hzrlki62slb8crjdmg558dqh-python3.13-docopt-subcommands-4.0.0-unstable-2020-01-06 \
  /nix/store/qz9r9di1baydhx6csvcvgwawidhrp2ym-python3.13-docopt-subcommands-4.0.0-unstable-2020-01-06-dist \
  /nix/store/pg57ar66vkq05v0mny9gkbdskv9r5g6j-python3.13-easyeda2ato-0.2.7 \
  /nix/store/0xdgyzbvg89l6nshn49b3rx9mqcmr27k-python3.13-easyeda2ato-0.2.7-dist \
  /nix/store/5f82w766f2lap33hacha4fjk75s3xp5x-python3.13-quart-schema-0.21.0 \
  /nix/store/78bq3c0260i75c3riqlvny5j6hassnpn-python3.13-quart-schema-0.21.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- python312Packages.atopile
- python312Packages.atopile.dist
- python312Packages.case-converter
- python312Packages.case-converter.dist
- python312Packages.docopt-subcommands
- python312Packages.docopt-subcommands.dist
- python312Packages.easyeda2ato
- python312Packages.easyeda2ato.dist
- python312Packages.eseries
- python312Packages.eseries.dist
- python312Packages.quart-schema
- python312Packages.quart-schema.dist
- python313Packages.case-converter
- python313Packages.case-converter.dist
- python313Packages.docopt-subcommands
- python313Packages.docopt-subcommands.dist
- python313Packages.easyeda2ato
- python313Packages.easyeda2ato.dist
- python313Packages.quart-schema
- python313Packages.quart-schema.dist

---
### `aarch64-linux`

  :white_check_mark: 20 packages built:

- python312Packages.atopile
- python312Packages.atopile.dist
- python312Packages.case-converter
- python312Packages.case-converter.dist
- python312Packages.docopt-subcommands
- python312Packages.docopt-subcommands.dist
- python312Packages.easyeda2ato
- python312Packages.easyeda2ato.dist
- python312Packages.eseries
- python312Packages.eseries.dist
- python312Packages.quart-schema
- python312Packages.quart-schema.dist
- python313Packages.case-converter
- python313Packages.case-converter.dist
- python313Packages.docopt-subcommands
- python313Packages.docopt-subcommands.dist
- python313Packages.easyeda2ato
- python313Packages.easyeda2ato.dist
- python313Packages.quart-schema
- python313Packages.quart-schema.dist

---
### `x86_64-darwin`

  :white_check_mark: 20 packages built:

- python312Packages.atopile
- python312Packages.atopile.dist
- python312Packages.case-converter
- python312Packages.case-converter.dist
- python312Packages.docopt-subcommands
- python312Packages.docopt-subcommands.dist
- python312Packages.easyeda2ato
- python312Packages.easyeda2ato.dist
- python312Packages.eseries
- python312Packages.eseries.dist
- python312Packages.quart-schema
- python312Packages.quart-schema.dist
- python313Packages.case-converter
- python313Packages.case-converter.dist
- python313Packages.docopt-subcommands
- python313Packages.docopt-subcommands.dist
- python313Packages.easyeda2ato
- python313Packages.easyeda2ato.dist
- python313Packages.quart-schema
- python313Packages.quart-schema.dist

---
### `aarch64-darwin`

  :white_check_mark: 20 packages built:

- python312Packages.atopile
- python312Packages.atopile.dist
- python312Packages.case-converter
- python312Packages.case-converter.dist
- python312Packages.docopt-subcommands
- python312Packages.docopt-subcommands.dist
- python312Packages.easyeda2ato
- python312Packages.easyeda2ato.dist
- python312Packages.eseries
- python312Packages.eseries.dist
- python312Packages.quart-schema
- python312Packages.quart-schema.dist
- python313Packages.case-converter
- python313Packages.case-converter.dist
- python313Packages.docopt-subcommands
- python313Packages.docopt-subcommands.dist
- python313Packages.easyeda2ato
- python313Packages.easyeda2ato.dist
- python313Packages.quart-schema
- python313Packages.quart-schema.dist
