From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] aks-mcp-server, az-pim-cli, chamber and 11 more: enable structuredAttrs
Date: Sat, 12 Dec 2026 11:06:41 +0000
Message-ID: <601020.c7650452551@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020#issuecomment-7650452551
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601020`
Commit: [`a331980aca014ec4e22f864b74f49ee90afd9832`](https://github.com/NixOS/nixpkgs/commit/a331980aca014ec4e22f864b74f49ee90afd9832) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a331980aca014ec4e22f864b74f49ee90afd9832..pull/601020/head))
Merge: [`fc54577a34c0920c77b121976d36d9bc69732082`](https://github.com/NixOS/nixpkgs/commit/fc54577a34c0920c77b121976d36d9bc69732082)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48873934987/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91q0svaa1l8hxwy0kakf5nmh33xnvwdy-container-structure-test-1.22.1 \
  /nix/store/0j6sdxzlzrk0xyyqgqwnxbzbpcp78dmy-func-1.20.1 \
  /nix/store/srkx0p1h1ja0pgjky9qnwi0rxzwgvwsn-civo-1.6.1 \
  /nix/store/4ks46s385xi2m8b08h03dawsp2vwscd6-chamber-3.1.5 \
  /nix/store/hkjp484pk8a5d1xs5blg85f9jafvc78w-fluxcd-operator-mcp-0.58.1 \
  /nix/store/i959f2665fx71nlds8sc4qhl5pxl2ms6-deck-1.70.1 \
  /nix/store/rvmzjqgm1d9nl5smb6163lm22p4zda1x-cmctl-2.6.2 \
  /nix/store/pygb5yna3ggpba7s4plc4zv3510l8b00-cloudfoundry-cli-8.19.1 \
  /nix/store/63q4dr9kqm20mmc1nghzm6k3c388f0ky-fluxcd-operator-0.58.1 \
  /nix/store/myw0xymxygc9cpd1wwrx0297mh1y2n5i-egctl-1.10.0 \
  /nix/store/s1v88khd4ywf266c7srgl7jzscwfwiab-aks-mcp-server-0.0.20 \
  /nix/store/7an5yj099vqxjladnmv846n4wrn55p5d-kube-router-2.8.1 \
  /nix/store/hg53lk5f3y06d6lk9l0mbpg26nh7aclh-glasskube-0.26.1 \
  /nix/store/cigpkgnhnd33yqy2rnpl0wxp6khn2rcz-az-pim-cli-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4bz9cx9r0pb68m03s5lgcdw10xiwhqv2-fluxcd-operator-mcp-0.58.1 \
  /nix/store/f3ynz1c6za2d6grvkxvln5gyx59ldzbb-deck-1.70.1 \
  /nix/store/8m2afj4msxc8rhxgjiqnhcgbjamx9xys-func-1.20.1 \
  /nix/store/xrjc0sjlsd49v1wc9nnjigahqarr8hax-cmctl-2.6.2 \
  /nix/store/h4mz4l3hp97bd318jzijkpakrbm1r1vq-kube-router-2.8.1 \
  /nix/store/f5h0h2wr5wvw0rvzkh9ccbgpw2sqp7x4-civo-1.6.1 \
  /nix/store/9xykj5p4f029nkrjzdj12p71fws35jns-aks-mcp-server-0.0.20 \
  /nix/store/23pfqsl9ilkr5sj4qxyql1z54npnya11-container-structure-test-1.22.1 \
  /nix/store/hz59c7fnwlq2j35kgx61fgxj76rr38ni-egctl-1.10.0 \
  /nix/store/wf9hpikziv0vnsb1kf52zn0dgid0v1sq-fluxcd-operator-0.58.1 \
  /nix/store/v15689hgwhd9j9adrfhnzdfi3idh1llq-chamber-3.1.5 \
  /nix/store/klrybdl0h8w17gh0b8yqlfaw4wmprvf9-az-pim-cli-1.16.0 \
  /nix/store/wvxycmic6imf91gdq0d3d0xz1mv75s7y-cloudfoundry-cli-8.19.1 \
  /nix/store/lgcxnr5lb7pl6np2053203ra4pckz3jg-glasskube-0.26.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ffa0aj8ixc51lca3a5sarcyxl9gmk07q-container-structure-test-1.22.1 \
  /nix/store/hkg63q279vjb5c6gmr75230pc8cf5khl-aks-mcp-server-0.0.20 \
  /nix/store/25if4nmz3yp0myfnmfny37jkxv5z2w9m-cmctl-2.6.2 \
  /nix/store/af14lbd7170syzgkni0jf0mmn6cvsvax-deck-1.70.1 \
  /nix/store/1w0zg34c3r0xdv32k3v456817qh6qb1f-civo-1.6.1 \
  /nix/store/hzyvgbbicj27vmwl6yf4jg43yggwwj5v-az-pim-cli-1.16.0 \
  /nix/store/8rb0k57bbzssiks05jcdj3my4qd1yvas-cloudfoundry-cli-8.19.1 \
  /nix/store/4v2kad0fcxlq3v7hphaniqa4h4qijvh6-egctl-1.10.0 \
  /nix/store/39yir7hn0kcsj57rybg2lxbaykgdw5cp-func-1.20.1 \
  /nix/store/rhsgdxr0z4c5g77glch556r6fflh57zx-glasskube-0.26.1 \
  /nix/store/w759cpwq5li7ps1myp558j45y0767q38-fluxcd-operator-mcp-0.58.1 \
  /nix/store/wrz3r57kzi7xw3yc1zla68clg3bpdgmm-chamber-3.1.5 \
  /nix/store/0x37nqrcqrlcr8dhgx3xc5gwcfi5x4j0-fluxcd-operator-0.58.1
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- az-pim-cli
- civo
- cloudfoundry-cli
- cmctl
- container-structure-test
- deck
- egctl
- fluxcd-operator
- fluxcd-operator-mcp
- func
- chamber
- kube-router
- glasskube
- aks-mcp-server

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- chamber
- civo
- cloudfoundry-cli
- cmctl
- container-structure-test
- deck
- egctl
- fluxcd-operator
- fluxcd-operator-mcp
- func
- az-pim-cli
- kube-router
- glasskube
- aks-mcp-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 13 packages built:

- aks-mcp-server
- az-pim-cli
- chamber
- civo
- cloudfoundry-cli
- cmctl
- container-structure-test
- deck
- egctl
- fluxcd-operator
- fluxcd-operator-mcp
- func
- glasskube
