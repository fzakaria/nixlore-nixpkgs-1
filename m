From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2svg: 0.2.3 -> 0.2.4
Date: Sat, 08 Mar 2025 03:51:17 +0000
Message-ID: <388111.c2707987723@nixpkgs.nixlore.dev>
In-Reply-To: <388111@nixpkgs.nixlore.dev>
References: <388111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388111#issuecomment-2707987723
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 388111`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/13733696557

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-388111-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6h5ch7mhd073l0sc465asjcg1alm3f3q-pdf2svg-0.2.4 \
  /nix/store/vk3m6hk9aka5rhn64i07sws9dkqnd0qj-python3.12-sphinxcontrib-bayesnet-0.4 \
  /nix/store/3c47p6k7kf998yzssffslabdnl6i7q7k-python3.12-sphinxcontrib-bayesnet-0.4-dist \
  /nix/store/6aq2ddpklm9yi2j9a1qddpnxdmdwb6kp-python3.12-sphinxcontrib-tikz-0.4.20 \
  /nix/store/32j21w2zlkpdlw57jcjhf8ff2jvnfyrv-python3.12-sphinxcontrib-tikz-0.4.20-dist \
  /nix/store/j12wgmqpszmf6bfyhlxcly6yapia0c17-python3.13-sphinxcontrib-bayesnet-0.4 \
  /nix/store/y8zhf12pjamv96cykcs781qnmxd68ng6-python3.13-sphinxcontrib-bayesnet-0.4-dist \
  /nix/store/yl05v7fmfnc1n2aysgca51mra7v3ln62-python3.13-sphinxcontrib-tikz-0.4.20 \
  /nix/store/pabayqy0pav4h27cww367qvy453wfmfk-python3.13-sphinxcontrib-tikz-0.4.20-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-388111-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/afsb0whz16hkyklqy6qd6wqppp4hrq8b-pdf2svg-0.2.4 \
  /nix/store/g6jg8h6rl4wz4y94r86x9lm3llxmq9g4-python3.12-sphinxcontrib-bayesnet-0.4 \
  /nix/store/3awc55f9yq6yqq7x2d5bnr8k8ljmw29d-python3.12-sphinxcontrib-bayesnet-0.4-dist \
  /nix/store/hh7dj95nix0b5d3rk2s3s32ikmhwlrbf-python3.12-sphinxcontrib-tikz-0.4.20 \
  /nix/store/v45bm215zf2sl1q9ds81mb3c38hwi841-python3.12-sphinxcontrib-tikz-0.4.20-dist \
  /nix/store/m7jsga0qa7jhpqcx49lkkkd040ynrd9r-python3.13-sphinxcontrib-bayesnet-0.4 \
  /nix/store/1imnl1lr70macbyh7lakkxsay2rrlgaw-python3.13-sphinxcontrib-bayesnet-0.4-dist \
  /nix/store/dgapr2bs4yfbin8my73cwc79k5g87dkl-python3.13-sphinxcontrib-tikz-0.4.20 \
  /nix/store/6994i03lj749s5mpi02yid0fjrd1dz8i-python3.13-sphinxcontrib-tikz-0.4.20-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-388111-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qs0vvbcggzzsj0cr72i0i0cmf505vbml-pdf2svg-0.2.4 \
  /nix/store/lh1lnvr37ak3vqnwz785kwvf144wi9p8-python3.12-sphinxcontrib-bayesnet-0.4 \
  /nix/store/hcvdqyj4l69913vdw4cg3z5cb0kqkl2z-python3.12-sphinxcontrib-bayesnet-0.4-dist \
  /nix/store/ilpsf52jcmvrcw9zj303m5v0sa8hn8h6-python3.12-sphinxcontrib-tikz-0.4.20 \
  /nix/store/4hiq84ypa1a54ci1nb4sby0c0mbcxh09-python3.12-sphinxcontrib-tikz-0.4.20-dist \
  /nix/store/3n0fh94s9ixhzbkh6fsmgi8s05a9fh5m-python3.13-sphinxcontrib-bayesnet-0.4 \
  /nix/store/jrb398dhq82y78315n6ygipa3bqcb3r9-python3.13-sphinxcontrib-bayesnet-0.4-dist \
  /nix/store/khi6v2jx9phf13p6m2dvwxq5kdx4v458-python3.13-sphinxcontrib-tikz-0.4.20 \
  /nix/store/3m17h9kjkn9fpiqh8a379w07hvrbh31l-python3.13-sphinxcontrib-tikz-0.4.20-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-388111-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nd2wzy7qz1qzj7m4lh0i273zy7qx1h39-pdf2svg-0.2.4 \
  /nix/store/vpmbywsfa0c65c5f093anb78kyrgw3rs-python3.12-sphinxcontrib-bayesnet-0.4 \
  /nix/store/jr3nh19dahikjs79x4nld1aw2qkayg7z-python3.12-sphinxcontrib-bayesnet-0.4-dist \
  /nix/store/pm0jx245adn1r3yr81w6ckhgpgvpgfn9-python3.12-sphinxcontrib-tikz-0.4.20 \
  /nix/store/bzs3fhvw2lj82b50jfax3n63ik12rhnn-python3.12-sphinxcontrib-tikz-0.4.20-dist \
  /nix/store/krgxc7vykcld9sfq9r8s3ljf0rz4dmkb-python3.13-sphinxcontrib-bayesnet-0.4 \
  /nix/store/gf8lm7nl8880izrk26wqwrim0009qpbw-python3.13-sphinxcontrib-bayesnet-0.4-dist \
  /nix/store/fidfq96mkh0rk7s6ws9ypcfrga1yxqmw-python3.13-sphinxcontrib-tikz-0.4.20 \
  /nix/store/063rnra14dyi7s1cp2dag5hmphpdh8dx-python3.13-sphinxcontrib-tikz-0.4.20-dist
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- pdf2svg
- python312Packages.sphinxcontrib-bayesnet
- python312Packages.sphinxcontrib-bayesnet.dist
- python312Packages.sphinxcontrib-tikz
- python312Packages.sphinxcontrib-tikz.dist
- python313Packages.sphinxcontrib-bayesnet
- python313Packages.sphinxcontrib-bayesnet.dist
- python313Packages.sphinxcontrib-tikz
- python313Packages.sphinxcontrib-tikz.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- pdf2svg
- python312Packages.sphinxcontrib-bayesnet
- python312Packages.sphinxcontrib-bayesnet.dist
- python312Packages.sphinxcontrib-tikz
- python312Packages.sphinxcontrib-tikz.dist
- python313Packages.sphinxcontrib-bayesnet
- python313Packages.sphinxcontrib-bayesnet.dist
- python313Packages.sphinxcontrib-tikz
- python313Packages.sphinxcontrib-tikz.dist

---
### `x86_64-darwin`

  :white_check_mark: 9 packages built:

- pdf2svg
- python312Packages.sphinxcontrib-bayesnet
- python312Packages.sphinxcontrib-bayesnet.dist
- python312Packages.sphinxcontrib-tikz
- python312Packages.sphinxcontrib-tikz.dist
- python313Packages.sphinxcontrib-bayesnet
- python313Packages.sphinxcontrib-bayesnet.dist
- python313Packages.sphinxcontrib-tikz
- python313Packages.sphinxcontrib-tikz.dist

---
### `aarch64-darwin`

  :white_check_mark: 9 packages built:

- pdf2svg
- python312Packages.sphinxcontrib-bayesnet
- python312Packages.sphinxcontrib-bayesnet.dist
- python312Packages.sphinxcontrib-tikz
- python312Packages.sphinxcontrib-tikz.dist
- python313Packages.sphinxcontrib-bayesnet
- python313Packages.sphinxcontrib-bayesnet.dist
- python313Packages.sphinxcontrib-tikz
- python313Packages.sphinxcontrib-tikz.dist
