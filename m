From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cheese, clapper, folio, gapless and 7 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 06:03:55 +0000
Message-ID: <600996.c7645957536@nixpkgs.nixlore.dev>
In-Reply-To: <600996@nixpkgs.nixlore.dev>
References: <600996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600996#issuecomment-7645957536
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600996`
Commit: [`2f5acd079a6e10db5e61d357eba9d92f36b4460d`](https://github.com/NixOS/nixpkgs/commit/2f5acd079a6e10db5e61d357eba9d92f36b4460d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f5acd079a6e10db5e61d357eba9d92f36b4460d..pull/600996/head))
Merge: [`8d214dffdd3063038e7e932a25d30d23185fdbef`](https://github.com/NixOS/nixpkgs/commit/8d214dffdd3063038e7e932a25d30d23185fdbef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48871948114/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1m987a2xpdvxmhjix64maf2j5l1i1iwd-clapper-0.10.0 \
  /nix/store/0r0is6wy2pkwjp99iwksyw1zb9vvfq55-folio-26.01 \
  /nix/store/r7svzs4i9x1zl1iagykwmaaq589a1dvp-unixbench-6.0.1 \
  /nix/store/qidlc44qk5lhmkrbc6kqd1brgj663064-notify-client-0.1.5 \
  /nix/store/vpr9jvnihj5m62nk6wsbsj2ilpsixfn4-pdf4qt-1.5.2.0 \
  /nix/store/z7s04j101wvnraj2nl1k3fjxqbnry4b7-cheese-44.1-man \
  /nix/store/hcfhgy7dp7bci7qp2yl7hlsnnp50dk6v-cheese-44.1 \
  /nix/store/7j8hh1v7fwycdcwifhjbbxhi6gy42h1c-pinit-2.2.0 \
  /nix/store/fsqdvsarzpylqryfchzphl55b0789w3n-plan9port-wayland-0-unstable-2025-11-26 \
  /nix/store/i6frzy84kl8ipq22y6887i0fxnmpyflb-gweled-1.0-beta1 \
  /nix/store/c9gf2ihqz3sffncziql5ws3z03r8lby7-quick-lookup-2.1.2 \
  /nix/store/401zm3pz3bjhgjjm9w8i1ixncnf24hqc-cheese-44.1-devdoc \
  /nix/store/czgcryb6zh0svdszgw67may9c81090xz-gapless-4.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7f63h6acb8ihy5xq2rdvw4xd8k6ps4mj-cheese-44.1 \
  /nix/store/34wviahb2zli1cnywcwj0dnwc9bfxslk-pdf4qt-1.5.2.0 \
  /nix/store/k60fgl5pvf50xfa5hb44mvajfdn8h8yr-folio-26.01 \
  /nix/store/shnih5ccv3gh3wgjl5crjbvdkb9dy1ly-pinit-2.2.0 \
  /nix/store/23ryc64k265wgb41xclc4qrxwhv8ag1c-quick-lookup-2.1.2 \
  /nix/store/wf3p04bi5vmfm68s3jlfs6dxxginjn7p-gweled-1.0-beta1 \
  /nix/store/aw7v2cj8dcsws9wapwqdfxza6cig4fmh-plan9port-wayland-0-unstable-2025-11-26 \
  /nix/store/jf17w10aj16l437ci70gkg82zmh6b9hr-notify-client-0.1.5 \
  /nix/store/8imm0rfcbh2k3wcakvx59h1znwvq5rhv-unixbench-6.0.1 \
  /nix/store/163pmm2sn5lcz66akbhjf17ji1irb2sp-cheese-44.1-devdoc \
  /nix/store/wycmfizs3rkkwr6p99mmi12ifsl4lbq9-clapper-0.10.0 \
  /nix/store/z59qxjbjk6py96rcn1rhxrr0jrwcaav3-gapless-4.6.2 \
  /nix/store/hjc05gbryk8j096pgjnib4ar2m2j4gpj-cheese-44.1-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vaa759mmgpa42816m5bl5mhy38mdhhxh-folio-26.01 \
  /nix/store/59vlzhski2ryskkh0740978hz28fz02s-unixbench-6.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- folio
- gapless
- gweled
- notify-client
- pdf4qt
- pinit
- plan9port-wayland
- cheese
- quick-lookup
- unixbench
- clapper

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- folio
- gapless
- gweled
- notify-client
- pdf4qt
- pinit
- plan9port-wayland
- cheese
- unixbench
- quick-lookup
- clapper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- folio
- unixbench
