From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] blogc, cadzinho, ffcast, gpxlab and 7 more: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 17:21:37 +0000
Message-ID: <600694.c7628704689@nixpkgs.nixlore.dev>
In-Reply-To: <600694@nixpkgs.nixlore.dev>
References: <600694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600694#issuecomment-7628704689
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600694`
Commit: [`a15fd3479708431e8290018d9a1d4c515c4e56ac`](https://github.com/NixOS/nixpkgs/commit/a15fd3479708431e8290018d9a1d4c515c4e56ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a15fd3479708431e8290018d9a1d4c515c4e56ac..pull/600694/head))
Merge: [`295cea32d8e41bc83f5a29cb9173c0a00a53e722`](https://github.com/NixOS/nixpkgs/commit/295cea32d8e41bc83f5a29cb9173c0a00a53e722)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48791505175/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/37q2fxf4hrs9y5i8ij8rmli9737bp90w-json2tsv-1.2 \
  /nix/store/ny5vqpa3pd4l6ixvsij0hjhz2828acjj-xchm-1.40 \
  /nix/store/awysy4jwibcb3i510798d05nnx78gqi8-rofi-screenshot-2024-09-27 \
  /nix/store/y0ifmk9g41v1lr5i3q7brk03jscjbkqz-nsxiv-34 \
  /nix/store/6sfvk8d0ar4zjv58zr7130p6rj78v4yw-nsxiv-34-doc \
  /nix/store/bq0qswffia49zj8mv87f6qa6rv8njkwd-gpxlab-0.7.0 \
  /nix/store/lz836jqfpi7m0phkhlqmkpr69j35jc7d-blogc-0.20.1 \
  /nix/store/9g58pzz3a0y6nsnrgdg7hkrv4s35aa70-qiec104-1.1.1 \
  /nix/store/hhc9is5jcjn97719rqj06332pccwf9a0-schemesh-1.0.3 \
  /nix/store/fkv67imybqb268kxp359qf14k2bwcz0w-ffcast-2.5.1 \
  /nix/store/qkdfvlaszv8l4rcaq3qrg0drqvc9fcd6-nsxiv-34-man \
  /nix/store/wf6j2pikfimvpd8mbq57wsid4p9vi9rd-cadzinho-0.6.0 \
  /nix/store/k8j6g9lpcmqhiddrmanljxglppwdgkg0-nnn-5.3 \
  /nix/store/9j27cw7gcq5d567yip969wk2b7r82blp-udig-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s9p9mb2kvlknnqsq76xn17yd7w2swark-schemesh-1.0.3 \
  /nix/store/vz35z8050wlby5qi0gwagswx3bkp9hbc-ffcast-2.5.1 \
  /nix/store/pfqgmm1aiir0n3yplzdj63xwp3kjvsj2-gpxlab-0.7.0 \
  /nix/store/5h5iys50ar3xlpffhnjgdnp721nd5750-rofi-screenshot-2024-09-27 \
  /nix/store/03lkmid03qav28dbpcgsnlly5xz0x01b-json2tsv-1.2 \
  /nix/store/vf8pg0wzq54q9sicaa4z15hl8xak387a-nsxiv-34-doc \
  /nix/store/grb6axh79j8qbw0r4gx6xnb9c7z7cxla-nsxiv-34 \
  /nix/store/pxcqrdzl62cih3df79k7hqdqmqn45qdn-blogc-0.20.1 \
  /nix/store/fxyj4f3wcvv14j1l0cd6vk309r860b4f-xchm-1.40 \
  /nix/store/bg5l6nnh49sld319l2xb64j965985s7n-nsxiv-34-man \
  /nix/store/1lda575k5xp1v3sblvmjmb8wnnll3y5p-cadzinho-0.6.0 \
  /nix/store/hyfak8gk95cbqx36vgaqrnz5kpf72kj3-nnn-5.3 \
  /nix/store/01zqb81q4h8c4m6xhh62mmb2qid9ci5h-qiec104-1.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9c6dh403wmhavmbpv75kinirdc61c7ay-nnn-5.3 \
  /nix/store/njwva4p8dzfly8kcai46ih0ia4q0hqsd-json2tsv-1.2 \
  /nix/store/wf5mjvlxj31921w67k2fqchs8zdybd8h-nsxiv-34-man \
  /nix/store/xfaq6j4s9jvxmnqla5yxmz8228q9f6rp-nsxiv-34 \
  /nix/store/xw0ix91fldb73k43381qm591qbf1i77y-schemesh-1.0.3 \
  /nix/store/r1f8ivnjp43agdkhp47wd5izvvwzrb28-nsxiv-34-doc \
  /nix/store/337w892yrzrg2mzddrnlrk0mfkdnvq2g-cadzinho-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- blogc
- gpxlab
- json2tsv
- nnn
- nsxiv
- qiec104
- cadzinho
- schemesh
- udig
- ffcast
- rofi-screenshot
- xchm

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- blogc
- gpxlab
- json2tsv
- nnn
- nsxiv
- qiec104
- cadzinho
- schemesh
- ffcast
- rofi-screenshot
- xchm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- cadzinho
- json2tsv
- nnn
- nsxiv
- schemesh
- blogc
- xchm

  :grey_question: 2 packages not supported on this runner:

- gpxlab
- qiec104
