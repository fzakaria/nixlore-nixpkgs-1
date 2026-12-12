From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] abracadabra, libcircle, nfs-ganesha, ntirpc and 4 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 06:07:27 +0000
Message-ID: <601000.c7646017265@nixpkgs.nixlore.dev>
In-Reply-To: <601000@nixpkgs.nixlore.dev>
References: <601000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601000#issuecomment-7646017265
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601000`
Commit: [`8ce21068d8c8da9fe61c4621fb1249ab6feb8973`](https://github.com/NixOS/nixpkgs/commit/8ce21068d8c8da9fe61c4621fb1249ab6feb8973) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ce21068d8c8da9fe61c4621fb1249ab6feb8973..pull/601000/head))
Merge: [`96a7b496d4575e04920a4b36fdbd753db9081c78`](https://github.com/NixOS/nixpkgs/commit/96a7b496d4575e04920a4b36fdbd753db9081c78)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48872391291/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ahmb1rr87y685bvnf80iaynzsdgbaps-mpifileutils-0.12.1-man \
  /nix/store/jn5ray7p4cckmz7c09h8r188r4jzfc9v-abracadabra-4.3.0 \
  /nix/store/s8sr2fcwjld4sg0lri02izxqp9hl5b3z-ntirpc-15.11-dev \
  /nix/store/rmq5b3nby1ihlasv1fkimjcb6mh74qd6-mpifileutils-0.12.1 \
  /nix/store/rsgx1ddhhpkz3afwjfrwrs0mxzba2rln-saunafs-5.12.0-dev \
  /nix/store/4a87lfadl1yihvm5lw8gjdidgw39fbdv-nfs-ganesha-15.13 \
  /nix/store/5c02dnvl34pi78g0s08p05ar6r0kd25n-qdng-1.0.1 \
  /nix/store/dc9xw7c0paf1h323iqfi3zn19a48w3h2-ntirpc-15.11 \
  /nix/store/rjp5b7lnzksy02bi01zynj74dv0qa0qh-libcircle-0.3-dev \
  /nix/store/sxlnwld3hc1ixd6vmcrg718q3zmbih7f-orangefs-2.10.1 \
  /nix/store/cd9q8dqbpd94dqi29wxgx1y5bpwvxacg-nfs-ganesha-15.13-man \
  /nix/store/2v8d392rx8ky89mank8hcb4vn2mx1xzm-saunafs-5.12.0-man \
  /nix/store/z2g2vg91f0zf8hqm46ilqydvwsnlpvca-qdng-1.0.1-dev \
  /nix/store/r8af5vs3bgy9gzbilhkm2nk4axmz13xm-libcircle-0.3 \
  /nix/store/pq8hv1kmi5kn8z7sni17k5nf78iwznvy-openmolcas-26.10 \
  /nix/store/gji87ahbz4hj45qfkbrajc9mcmpcsfs2-saunafs-5.12.0 \
  /nix/store/vwsrcv6kad4cd26ngl58hxawmcxz9604-mpifileutils-0.12.1-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0i5vz0r26p8x9by6zc3r0qri1ppsydh6-libcircle-0.3-dev \
  /nix/store/nrgqcbvmlvzr88mxfa3dpirk6nhgad2v-nfs-ganesha-15.13 \
  /nix/store/xn07xq5lmynnwhfj5qjzk496himbdb4n-saunafs-5.12.0-man \
  /nix/store/jmg2ji55xwgqps7i9r5k67j4iirl8v25-abracadabra-4.3.0 \
  /nix/store/j83gmj4ibx4i390lnnqy57amj6qqrl9w-ntirpc-15.11 \
  /nix/store/8bnaqzass0fc84j967cd09arys571rqm-mpifileutils-0.12.1-dev \
  /nix/store/sys3rhj83x4m8q0lia7i71255h3zm5j6-saunafs-5.12.0 \
  /nix/store/rr18zg4ggx9vfcx5sv9hych5krrvja4r-mpifileutils-0.12.1-man \
  /nix/store/jf7fm7cfcrssjrpiw61xqrldmmk6pw6r-mpifileutils-0.12.1 \
  /nix/store/pv71mjhw6lsma8qygs79hxk0kfa5wjhc-nfs-ganesha-15.13-man \
  /nix/store/97bkailqr80j92km45xjvcsh76jpmawq-saunafs-5.12.0-dev \
  /nix/store/jymyncz6wxxgkhjz0j4s8aqkkc299sc4-libcircle-0.3 \
  /nix/store/9faiglxnlzkzaavjxxkz4fk4vyx23lwd-openmolcas-26.10 \
  /nix/store/rkm6ng9wy69iviiqavzbb95q0q0z22nc-qdng-1.0.1-dev \
  /nix/store/kgiq3bp96z5541cj7hl3vndjwkrd1pmj-ntirpc-15.11-dev \
  /nix/store/ix69yn218gv2r09didgwjdfyswlbv3w1-qdng-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- libcircle
- mpifileutils
- ntirpc
- nfs-ganesha
- orangefs
- qdng
- saunafs
- openmolcas
- abracadabra

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- libcircle
- mpifileutils
- ntirpc
- nfs-ganesha
- qdng
- saunafs
- openmolcas
- abracadabra
