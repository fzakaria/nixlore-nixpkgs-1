From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cd-hit, charliecloud, hp2p, ior and 4 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:49:45 +0000
Message-ID: <601015.c7648634794@nixpkgs.nixlore.dev>
In-Reply-To: <601015@nixpkgs.nixlore.dev>
References: <601015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601015#issuecomment-7648634794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601015`
Commit: [`2d82173973a0c250ffe1535d37405b070fa5e6ad`](https://github.com/NixOS/nixpkgs/commit/2d82173973a0c250ffe1535d37405b070fa5e6ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d82173973a0c250ffe1535d37405b070fa5e6ad..pull/601015/head))
Merge: [`2e28c56a849acff639237a08137a2b437062708c`](https://github.com/NixOS/nixpkgs/commit/2e28c56a849acff639237a08137a2b437062708c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48873498787/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/559bws0y0yw8q4cq1l5mvvw26jxli266-irods-5.0.2 \
  /nix/store/j4lj1ilr79b12yjdp42hwivmgcbhlahk-libmatheval-1.1.11 \
  /nix/store/9qac33l8lqdvv9p3pcqlz77dw58nfbz7-ior-4.0.0 \
  /nix/store/5snc323lnm12782gbjx13lpyay1jry8z-charliecloud-0.38 \
  /nix/store/qijbbgx94yprxjmgs6l6x04j09jcycb5-netcdf-fortran-4.4.5 \
  /nix/store/jlnzgnl29g7fhyshciafkynf27vi6ban-irods-icommands-5.0.2 \
  /nix/store/faxwp8sf3hh25m24ivf53xv6hyny5fr4-h5utils-1.13.3 \
  /nix/store/v1ncvf0ig9jhmirzm8pqbrhl3lljfvp9-hp2p-4.2 \
  /nix/store/maa79fwjclh8qmhbpqhripwpfmngfs3l-stacks-2.68 \
  /nix/store/k0x8jf5bjyx21dax5gndknidyafy1wbd-cd-hit-4.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0cxgkhrzlgdj8c890gv90x9sq2v30gh8-libmatheval-1.1.11 \
  /nix/store/qxhllzqlgaqxwbfh6ib061grnyd6nfjp-irods-icommands-5.0.2 \
  /nix/store/x89464n8qgrk7dcg0dh60sf4390hidj2-irods-5.0.2 \
  /nix/store/c0l34km2b6cbgbxxssgx3sl6pv2pp4h5-ior-4.0.0 \
  /nix/store/y1j23bf8j7nvg21wvp3hxxsj18mizhng-netcdf-fortran-4.4.5 \
  /nix/store/hm90d3mz4a3qg13380f9nl32vf85k442-stacks-2.68 \
  /nix/store/vqp5nal2avqqry5d49mm40wy3dxj6cwb-cd-hit-4.8.1 \
  /nix/store/v12943frkvzz2p36qkkf9j868ljbjhyv-hp2p-4.2 \
  /nix/store/4vyxj2pfskpsfndcnkm9cawhn4sz1v5p-charliecloud-0.38 \
  /nix/store/126409kgyq0xwzwiry4wq6n5mnr4j4m3-h5utils-1.13.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fb94fc3xdxil7rx36nvf2lxlwxgdc3k6-h5utils-1.13.3 \
  /nix/store/ndcq9fh3zm6h1rj19cpxc9fi8f244b2c-netcdf-fortran-4.4.5 \
  /nix/store/9nq7g7frpvlp4j0h2rgkhl8qdc59cxhl-libmatheval-1.1.11 \
  /nix/store/msjsdvzip88lcrfj4c2iz1q3k7szp0xn-cd-hit-4.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- h5utils
- cd-hit
- ior
- irods
- irods-icommands
- libmatheval
- netcdffortran
- stacks
- charliecloud
- hp2p

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- h5utils
- charliecloud
- ior
- cd-hit
- irods
- libmatheval
- irods-icommands
- stacks
- netcdffortran
- hp2p

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- cd-hit
- h5utils
- libmatheval
- netcdffortran
