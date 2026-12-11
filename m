From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] apcupsd, autorevision, fpart, grails and 5 more: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 19:42:45 +0000
Message-ID: <600699.c7632478237@nixpkgs.nixlore.dev>
In-Reply-To: <600699@nixpkgs.nixlore.dev>
References: <600699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600699#issuecomment-7632478237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600699`
Commit: [`205261fa32e5e767e40e9598958e9457eba5478c`](https://github.com/NixOS/nixpkgs/commit/205261fa32e5e767e40e9598958e9457eba5478c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/205261fa32e5e767e40e9598958e9457eba5478c..pull/600699/head))
Merge: [`f15aeddf00db6cb3fab88ac5d76905af976be9d0`](https://github.com/NixOS/nixpkgs/commit/f15aeddf00db6cb3fab88ac5d76905af976be9d0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48792131000/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nxp7q13kn7k9y4sv7s3xhcj7rrd4r374-opkg-utils-unstable-2014-10-30 \
  /nix/store/bv2vxr31rxd8sg52v72b761hfy3q8qvq-grails-7.0.0-M3 \
  /nix/store/7rc4mlkqv93fq93iqbq3j774q7rrk1ai-jing-trang-20181222 \
  /nix/store/w60h7rwc6d8b6zi3fznd4bxwqmvf8lb0-xmloscopy-0.1.3 \
  /nix/store/jrhn9bd1dnvc6g10cm498b6mfpgsj4m9-ngrep-1.49.0 \
  /nix/store/6y65cvfp85c5pqfi63hcc7vhzin5fwyw-autorevision-1.22 \
  /nix/store/cam6f8cg7sqfmclmldxgpsnxdqi2i642-apcupsd-3.14.14 \
  /nix/store/j8m7wdnwpcyaiq3ld88msxhbka3v04nm-ucspi-tcp-0.88 \
  /nix/store/86hkxdhd5h2nbkc8wwljd21c00z9h8kg-fpart-1.7.1 \
  /nix/store/h7qx521i2hyv5xk51zb36f94z914kfmb-woeusb-5.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vmf8fzkcqsl809hyfki4ikvfxdz2grx-fpart-1.7.1 \
  /nix/store/mmfg3y594k498yq4z61hagyar46was0f-ucspi-tcp-0.88 \
  /nix/store/f61yf0yrb15dppvi1fqhpc8m2m39il29-grails-7.0.0-M3 \
  /nix/store/riwb2bmc90pf4v07yblcqbicm9ahq6w9-xmloscopy-0.1.3 \
  /nix/store/s4axkg5xj5bai901y2vlsar80b8pgl2p-autorevision-1.22 \
  /nix/store/7s95plpb3pgid00rdckn1cga9cvka9a6-jing-trang-20181222 \
  /nix/store/rhfm116xrg58bj1c0g337fc1y4cvznrj-apcupsd-3.14.14 \
  /nix/store/dmhn96ri8a3bi1vfmrvy8qvkcpy4907s-opkg-utils-unstable-2014-10-30 \
  /nix/store/qcsdahb0l8c2ipa656kq3iqch2zc1xjx-ngrep-1.49.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nmc33bfcml8hv020zl5cakzi7bsysa9p-xmloscopy-0.1.3 \
  /nix/store/cszca8prrv3i7d76gmwl8666nazl3iqv-fpart-1.7.1 \
  /nix/store/887iyjlwdd89inlmia4566691lrx2771-apcupsd-3.14.14 \
  /nix/store/va391l3i54w94nxhd65ibdpkwylswmcq-opkg-utils-unstable-2014-10-30 \
  /nix/store/j0v1q8v36pgfgxpkc8m3ccm8zwcw7m4i-ngrep-1.49.0 \
  /nix/store/37v85vwppbli59ppr7bwmdakh5lavalz-autorevision-1.22 \
  /nix/store/5jfz3pm6d86rsqmvclij4ygmdbcz9634-jing-trang-20181222
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- fpart
- grails
- autorevision
- ngrep
- opkg-utils
- ucspi-tcp
- woeusb
- apcupsd
- jing-trang
- xmloscopy

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- fpart
- grails
- autorevision
- ngrep
- opkg-utils
- ucspi-tcp
- apcupsd
- jing-trang
- xmloscopy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- apcupsd
- autorevision
- fpart
- jing-trang
- ngrep
- opkg-utils
- xmloscopy
