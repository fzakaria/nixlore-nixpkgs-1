From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] empty-epsilon, kea, linuxPackages.jool, lldpd and 3 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 06:17:40 +0000
Message-ID: <601014.c7646182375@nixpkgs.nixlore.dev>
In-Reply-To: <601014@nixpkgs.nixlore.dev>
References: <601014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601014#issuecomment-7646182375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601014`
Commit: [`a5731fec5057d1ac007f01e0d2c5d3ff25d7aca5`](https://github.com/NixOS/nixpkgs/commit/a5731fec5057d1ac007f01e0d2c5d3ff25d7aca5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5731fec5057d1ac007f01e0d2c5d3ff25d7aca5..pull/601014/head))
Merge: [`e3b8c181f559063a70983a7aeeb808d5bee0a4e1`](https://github.com/NixOS/nixpkgs/commit/e3b8c181f559063a70983a7aeeb808d5bee0a4e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48873278828/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yzxhmgpywrd6gnfk6f74zbcja6070lxn-powertop-2.16.1-man \
  /nix/store/ghbxp2jhxabq3ksy1idb12p6wcz313ky-s0ix-selftest-tool-0-unstable-2025-07-01 \
  /nix/store/p9mfqqxfsq2kx7ydbkmlwj00wykx5bkz-jool-4.1.15-6.6.164 \
  /nix/store/hfzhscm7ja8c7vqk35b86pj57j0b8h4b-pass-update-2.2.1 \
  /nix/store/wwm9z880k7mdjys0brmz4ii2ac612b4m-jool-4.1.15-6.18.67 \
  /nix/store/ccdn15q563kd2hc4jp75sais88ppq6g4-empty-epsilon-2024.12.08 \
  /nix/store/qf8a6bwpxnl1mkf8sqnk1liaqg3dgqp3-facter-4.10.0 \
  /nix/store/gj01fijyrpdp1adr0l2x8fbnj3sxb7dd-kea-3.2.1 \
  /nix/store/aqwbdmwgczdsnmi4xsp3ii6h9c9amz06-jool-4.1.15-7.3.8 \
  /nix/store/zsa1f6lprbawfc22j191ca5dz7c72a47-jool-4.1.15-7.3.8 \
  /nix/store/0dwlp3ybvrw3hds6w0x45nfcysan48vl-tuned-2.28.0-doc \
  /nix/store/7cgwqrxmvjm24817minlggl2ixwjj6ck-powertop-2.16.1 \
  /nix/store/pqm6mgzsbmvbjpan1w7k7498m4gpp5sc-jool-4.1.15-6.12.121 \
  /nix/store/64yzv7r8z8nsyzlqnb8dardli1kgalbf-virt-what-1.27 \
  /nix/store/0m1798s3gv1i0j2p9db3qch7z70hkrgw-kea-3.2.1-python \
  /nix/store/0mn508xz5b9anw0nb5jhg6phajqmp7y6-jool-4.1.15-6.1.194 \
  /nix/store/x1yaybm3qx4gjv5v3j56cr6abpfp7cxf-lldpd-1.0.23-doc \
  /nix/store/52limdb54cp85qmak24yg0s06vpd3bwa-jool-4.1.15-7.3.8 \
  /nix/store/5anpnplm9wxhkym95fr0ac5wwwhiylds-lldpd-1.0.23 \
  /nix/store/9isc3civkaabnyzfrbq3yywvk1sfn9zx-kea-3.2.1-doc \
  /nix/store/fhyrnj4s1gn3azjrnjd81av4jafcqyw6-tuned-2.28.0-man \
  /nix/store/n7xb0flwhkj0x9lhwsbndkym0crpz2c1-lldpd-1.0.23-man \
  /nix/store/lgyxrcs962rdhgcr188jy1s6m3bd1xgr-tuned-2.28.0 \
  /nix/store/l7vws2ra2xabxy3idn3jzvnbpkvvx6ys-lldpd-1.0.23-dev \
  /nix/store/iqhl5pca9rq2jm5d3czfn7xkv45ynlpn-jool-4.1.15-6.18.67
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dw9sbyg7d5akbbzlngyks3rmngmpmi27-kea-3.2.1-doc \
  /nix/store/pj9i24mi6lbp00xvzim3sd0cjq1j44ym-jool-4.1.15-6.18.67 \
  /nix/store/b8yvcbxy8viinzwdghcm9asb7xx8hg53-kea-3.2.1 \
  /nix/store/96vdw5ghpcv7vvykcf4yjx41dgjfpa75-tuned-2.28.0-doc \
  /nix/store/b8i06if2dlg6ks157qss2n365nxg4j6i-lldpd-1.0.23-doc \
  /nix/store/czhzskv0k2myvgv1lbx708j28nr24spb-powertop-2.16.1 \
  /nix/store/bnz3yjm5cqkryqcigvnhpj9wh79z4x25-jool-4.1.15-7.3.8 \
  /nix/store/c5v9421238d3sn1h1z4a3r20y4qq7crp-jool-4.1.15-6.6.164 \
  /nix/store/0hfs3kab0bk338cp23920fdnq9cpzw3i-facter-4.10.0 \
  /nix/store/6n2rnih3qz689pkknyh0mil5sd18j3qa-jool-4.1.15-6.1.194 \
  /nix/store/7qrgvyyy5gjgghi0z898k48a0rkw1468-jool-4.1.15-6.12.121 \
  /nix/store/smcm9z73mlcs3skcjkl2sdbf6r0bj4hp-lldpd-1.0.23-dev \
  /nix/store/iycis0d1nrpgcv3z14fndmxx534qxmzs-kea-3.2.1-python \
  /nix/store/42w4z10xx9nd2ixyai0kgh052mglwjyv-pass-update-2.2.1 \
  /nix/store/idpnhnya3s87wfk5qn5597184rc1x0qw-virt-what-1.27 \
  /nix/store/sfysw97l3hibvxi7mqjafmpzzcw41v9n-empty-epsilon-2024.12.08 \
  /nix/store/93i0g3zblx6lk4c3367r2ifdagxm18id-lldpd-1.0.23-man \
  /nix/store/phx5vwya5qdlfsy3a68ryfchjfbkfjx2-tuned-2.28.0 \
  /nix/store/zphbyqpks4fhiy0zn8ag7bz0pnsjqrbx-tuned-2.28.0-man \
  /nix/store/mp140x0i60wligcrg35f56b2afn2jrv2-powertop-2.16.1-man \
  /nix/store/hy0g14a2vs8j0370gk0dpcq51klpqj4l-lldpd-1.0.23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b6b5p1pnx5kizm4qw8yp0wj2p351fp5i-lldpd-1.0.23-dev \
  /nix/store/4r6cnjy8f8cq2nys2vk782qi3lc0dda3-kea-3.2.1-python \
  /nix/store/hwhm9wjvc18sif6820n6lw3yjp91894r-lldpd-1.0.23-doc \
  /nix/store/zcg15ah4jwcs8hxikq2mnp8klxh65aqp-pass-update-2.2.1 \
  /nix/store/n8v2gjnwzjm8dga5hzgdbwvq6ynvrqd3-kea-3.2.1 \
  /nix/store/zw35drj5icpj4b5hjziq3m9knf9ms39l-lldpd-1.0.23 \
  /nix/store/caqn1fhacxfszpsqwypmrcphrgy5llck-lldpd-1.0.23-man \
  /nix/store/lin52qsw0k695sl67zy96qmw4dfywdvp-kea-3.2.1-doc
```
---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- kea
- linuxKernel.packages.linux_6_1.jool
- linuxKernel.packages.linux_6_12.jool
- linuxPackages.jool (linuxKernel.packages.linux_6_18.jool)
- linuxKernel.packages.linux_6_6.jool
- linuxPackages_latest.jool (linuxKernel.packages.linux_7_3.jool)
- linuxPackages_xanmod.jool (linuxKernel.packages.linux_xanmod.jool)
- facter
- linuxPackages_xanmod_latest.jool (linuxKernel.packages.linux_xanmod_latest.jool, linuxPackages_xanmod_stable.jool)
- linuxPackages_zen.jool (linuxKernel.packages.linux_zen.jool)
- lldpd
- passExtensions.pass-update
- powertop
- s0ix-selftest-tool
- virt-what
- tuned
- empty-epsilon

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- kea
- linuxKernel.packages.linux_6_1.jool
- linuxKernel.packages.linux_6_12.jool
- linuxPackages.jool (linuxKernel.packages.linux_6_18.jool)
- linuxKernel.packages.linux_6_6.jool
- linuxPackages_latest.jool (linuxKernel.packages.linux_7_3.jool)
- lldpd
- passExtensions.pass-update
- powertop
- facter
- virt-what
- tuned
- empty-epsilon

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- kea
- lldpd
- passExtensions.pass-update
