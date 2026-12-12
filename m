From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avrdude, lftp, spek, srecord: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 10:33:49 +0000
Message-ID: <601018.c7650017245@nixpkgs.nixlore.dev>
In-Reply-To: <601018@nixpkgs.nixlore.dev>
References: <601018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601018#issuecomment-7650017245
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601018`
Commit: [`d0b8e4680ee3eb85b2bd27ba4cb9e10a1c0cde75`](https://github.com/NixOS/nixpkgs/commit/d0b8e4680ee3eb85b2bd27ba4cb9e10a1c0cde75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0b8e4680ee3eb85b2bd27ba4cb9e10a1c0cde75..pull/601018/head))
Merge: [`81534bbeda04892290eab68689b89c3852fc1919`](https://github.com/NixOS/nixpkgs/commit/81534bbeda04892290eab68689b89c3852fc1919)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48873715785/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lqjnzi4sazx7ibvwzdqgvnnx8irpr2qw-avrdude-8.3 \
  /nix/store/c87xwcnp3581djw0mg6gmhwj9q2gxz9v-klipper-firmware-mcu-0.14.0-unstable-2026-12-03 \
  /nix/store/6mc8yaqgcw82zg51jq9ccsbp4fhx0nii-opentx-2.3.15 \
  /nix/store/zz53qyg66kglidc2k7ri8zms6m5l5zzr-qmk-1.2.0-dist \
  /nix/store/1vmjpdsqpa4cpy7yv6wghgdck2jl7r6c-nitrokey-pro-firmware-0.15 \
  /nix/store/fv64q2ar3ci39y82bfa6mb8sm9wd91h9-klipper-flash-mcu \
  /nix/store/yy7slb2ya88zaxxkiqwbkca85gjsyfbm-lftp-4.9.3 \
  /nix/store/xvr9yng6x82k9wa4mvxmyj5j03s7s4zg-go-away-0.7.0 \
  /nix/store/ml5011pd1gibifhad51ka4rkx636l3cf-ravedude-0.3.0 \
  /nix/store/fcjbm8bj61598bvlsfdx1i9pjw4df504-qmk-1.2.0 \
  /nix/store/4gawwkpciwrz0pn1df1f1i0gb3b2k2q8-spek-0.8.5 \
  /nix/store/2yp8xv2m2xx8fjpiqxzkdb8ai9q2ks9x-tinygo-0.45.0 \
  /nix/store/03f7mzrh02x1d1gdsdxccqy9gbyr4cmv-srecord-1.64 \
  /nix/store/3dydazswg93cdnshnr3lm54yr2l9kw31-git-ftp-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v4bj20hivp44ipkw2lgkxmkwi2b625l1-spek-0.8.5 \
  /nix/store/cmfw5arxv74896cp278yhyikwpf82gxn-tinygo-0.45.0 \
  /nix/store/n21q63v4sszy7mg4yyg61289xgc8bvg0-git-ftp-1.6.0 \
  /nix/store/1hkxphq8sr5snnzi4xlz4ys42yidhmi0-lftp-4.9.3 \
  /nix/store/b724zk511zk91avvg43sc2prh62bz7s1-avrdude-8.3 \
  /nix/store/bz32ygk9w5qv6jpxds229qag6mxpn5pc-ravedude-0.3.0 \
  /nix/store/xm1ym5ffwm69nh5wrscn72v2209gjlhv-klipper-flash-mcu \
  /nix/store/fcdhhraq47amcgg34z86sfgv35vbpk6k-srecord-1.64 \
  /nix/store/6ypz3ncffdxia8icxa1s9zqhznfzw2b9-klipper-firmware-mcu-0.14.0-unstable-2026-12-03 \
  /nix/store/080jzhja2zr5rl7gbmzpgyzh3wc11pzs-nitrokey-pro-firmware-0.15 \
  /nix/store/fdbmfjpxhcm9hv9wxw44c9qpd5lrfpjy-go-away-0.7.0 \
  /nix/store/vn8knzk9qbc3dhwdpgwhciy1ybzgfvyq-opentx-2.3.15 \
  /nix/store/q0b9mmgdm6yv94ymj0g31kzrqy287b3h-qmk-1.2.0 \
  /nix/store/1w8z781y9dgqxkz5fyj6zd9b67b2dfrm-qmk-1.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cfk4x9x04pfw5d038cdvrdr5vmgd5hbx-go-away-0.7.0 \
  /nix/store/v3apv74c6mlx2a1zajsib6r9qs903nzl-tinygo-0.45.0 \
  /nix/store/v4rg4n37h8pxfbaqqhq8bwfkz40x0aa0-srecord-1.64 \
  /nix/store/c7jspzii9p4a5l5fqir3djm6dn46hfpw-qmk-1.2.0-dist \
  /nix/store/yhwqpqy78ms7a62f34lyd6i0x6h2k8vq-lftp-4.9.3 \
  /nix/store/m6vpxbbl46nhh86rfzxfqx14dzy25qnj-avrdude-8.3 \
  /nix/store/81c7chhk92s2ffvj8yca6drw5prf2qp2-ravedude-0.3.0 \
  /nix/store/dybpvil7hvikvhcr770ca4hnmw545v7f-spek-0.8.5 \
  /nix/store/qskpp4wy8q0aabpcl7dpbcrijwg0wssc-git-ftp-1.6.0 \
  /nix/store/fknb6dqb1crfj3xycs10qrz11l6srn6c-nitrokey-pro-firmware-0.15 \
  /nix/store/lssinflda12l9b308lpmr95ilnm8bydk-qmk-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- git-ftp
- avrdude
- klipper-firmware
- lftp
- nitrokey-pro-firmware
- go-away
- klipper-flash
- ravedude
- qmk
- srecord
- tinygo
- opentx
- spek

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- git-ftp
- avrdude
- klipper-firmware
- lftp
- nitrokey-pro-firmware
- go-away
- qmk
- ravedude
- klipper-flash
- srecord
- tinygo
- opentx
- spek

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- avrdude
- git-ftp
- go-away
- lftp
- nitrokey-pro-firmware
- qmk
- ravedude
- spek
- srecord
- tinygo
