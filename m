From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dasht, fbcat, hr, mwic and 5 more: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:02:57 +0000
Message-ID: <600701.c7632968823@nixpkgs.nixlore.dev>
In-Reply-To: <600701@nixpkgs.nixlore.dev>
References: <600701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600701#issuecomment-7632968823
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600701`
Commit: [`067b0163c8e2dec54c5916c1cd4c115c20479e7e`](https://github.com/NixOS/nixpkgs/commit/067b0163c8e2dec54c5916c1cd4c115c20479e7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/067b0163c8e2dec54c5916c1cd4c115c20479e7e..pull/600701/head))
Merge: [`56c57a86e7640957fb98fe8d5ff2f2d62e8034e3`](https://github.com/NixOS/nixpkgs/commit/56c57a86e7640957fb98fe8d5ff2f2d62e8034e3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48792343462/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y2fnkg7gr3d6zj0811p9dvb0pbq70cwy-sfeed-2.4 \
  /nix/store/g05xiinrnfi2z36ml5k3qn49g7yi82c3-taskserver-1.1.0 \
  /nix/store/nvkc9amjgbj911w161sjnqnspq0m342a-fbcat-0.5.2 \
  /nix/store/shy7v2qrg7480g3ad6sljx63s8rkhxq1-pipes-1.3.0 \
  /nix/store/mf5dx5y1kv45kk9b4v0n97wd5wlczhqh-yaft-0.2.9 \
  /nix/store/6w3iwrrswyajd4q3ph8animj8jy6mvfs-vimer-0.2.0 \
  /nix/store/9g0bnj3zhg4cw6i60mbn63l7xnw37dr4-dasht-2.4.0 \
  /nix/store/plgxbh912zk2za5w0pi99vrnw36irsv4-hr-1.5 \
  /nix/store/xgjdwg1x73clrgj3z1pkxks443nym4jj-mwic-0.7.10 \
  /nix/store/b91a2qcn9cyf0hncnyd3szlrh8mw20xi-yaft-0.2.9-terminfo
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5za0drpyn8qljx5d8ja4q7j71z8wf7rk-yaft-0.2.9 \
  /nix/store/jz1xxc8wmrji3mmvc1gs58vy3cqs294v-yaft-0.2.9-terminfo \
  /nix/store/d2z6p2wk75vbfy3bmng4v0g80yp7qrkp-taskserver-1.1.0 \
  /nix/store/ymli1f27jba28q2kjvfc60qzca8rxb64-hr-1.5 \
  /nix/store/rgcdcjkbfj6z2cwp8xnyvc9szsskn9dz-fbcat-0.5.2 \
  /nix/store/in3hqmz0kzd5c9vy53x6hwfsmns16lhz-mwic-0.7.10 \
  /nix/store/zs4m9s37ari0q23md50x4ydbi60fsh9w-dasht-2.4.0 \
  /nix/store/wgcz228kdhfyrjj1ffgf06h064n0k7sz-vimer-0.2.0 \
  /nix/store/gc9rc4jb0l8ycpm8vr1zqkfilrf8b0s5-pipes-1.3.0 \
  /nix/store/wn3m5vlxx1g9yfzzns3vy6qi48fazqpp-sfeed-2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pdq4hxk2yp6qqf9wh17sw2mfflska74p-hr-1.5 \
  /nix/store/x218r0804pvm11rx7n03niqmpxgj4l5n-pipes-1.3.0 \
  /nix/store/qrzzadhmxpkdrsram64phi5ksdy5jg8c-sfeed-2.4 \
  /nix/store/nhklbn4m7czs43xnf88y0ncr7knbnb0l-mwic-0.7.10 \
  /nix/store/bc73sdwbbr6xxb5lzy8nfq2q4bamqjja-vimer-0.2.0 \
  /nix/store/fqch9rvi1z0ssp6zyfag094kg3y43ha5-dasht-2.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- hr
- dasht
- pipes
- sfeed
- taskserver
- vimer
- yaft
- fbcat
- mwic

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- hr
- dasht
- pipes
- sfeed
- taskserver
- vimer
- yaft
- fbcat
- mwic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- dasht
- hr
- mwic
- pipes
- sfeed
- vimer
