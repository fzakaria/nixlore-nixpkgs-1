From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] davmail, dupd, dynamic-colors, jpm and 7 more: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 18:39:02 +0000
Message-ID: <600698.c7630902895@nixpkgs.nixlore.dev>
In-Reply-To: <600698@nixpkgs.nixlore.dev>
References: <600698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600698#issuecomment-7630902895
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600698`
Commit: [`e187e8ad57125b919c5fb29cb1bae38ce1797d5d`](https://github.com/NixOS/nixpkgs/commit/e187e8ad57125b919c5fb29cb1bae38ce1797d5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e187e8ad57125b919c5fb29cb1bae38ce1797d5d..pull/600698/head))
Merge: [`e45230e7f1c74159828dc9fe0fa4d855af6d841b`](https://github.com/NixOS/nixpkgs/commit/e45230e7f1c74159828dc9fe0fa4d855af6d841b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48791923373/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j911pa8p18dq0g1v56lkqhnpf89zss9d-davmail-7.1.0 \
  /nix/store/dwrr29jzl0r6qxkaljv74r76z93bcslq-optar-20150210 \
  /nix/store/jwmry9v2dl42bwa1n426ywp8f537klas-pulseaudio-ctl-1.70 \
  /nix/store/qmcsbxw9x1pl7kdvi054iapd24x3f7vr-dynamic-colors-0.2.5 \
  /nix/store/xvx44w7h9hy9w0707s8dx32an5dyy8nj-usb-modeswitch-2.6.2 \
  /nix/store/hzcissz3nlbdz9lr8g32rvf06gqih9x3-snipes-20240317 \
  /nix/store/5arm9wzrwpq0sapccr908qy3iynpnx13-redoflacs-0.30.20190903 \
  /nix/store/01dzcr5lxdbgqzs45whldmww848kgy1i-jpm-1.2.0 \
  /nix/store/6rkd4aq9y3xw75ld1nmm0s8z0l820jz3-minicom-2.11.1 \
  /nix/store/xivdrar391hv742k4382safahhwzcpxx-dupd-1.7.3 \
  /nix/store/4fvwx8srp9045icrbx491ai8r39rn2wm-pmccabe-2.6 \
  /nix/store/qi589dyxvl2jybzfmywc9nbw1vw9jfk6-usb-modeswitch-data-20251207
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nd4y6w4hf19mmliikphclq3h0f2ayyj6-optar-20150210 \
  /nix/store/wh10lkianfnk5c5xlxcg4h1rpaxpzxil-snipes-20240317 \
  /nix/store/0gnwvfw9a19039ifmpdzm2fsmjacf9y7-dynamic-colors-0.2.5 \
  /nix/store/jy9xf31vrq6vq13gcfdxcijqri3pgzpx-minicom-2.11.1 \
  /nix/store/i1l83bzk1125gih62p40crs5zrys39j0-jpm-1.2.0 \
  /nix/store/5q9y7c133x0c1sbnriilzbnb5zkv051b-usb-modeswitch-data-20251207 \
  /nix/store/1s9nnaclc00lpwhg60g1faqhqfnnidrd-pulseaudio-ctl-1.70 \
  /nix/store/xw2bplc2mr3941zl2vy01h66bzp4np5z-redoflacs-0.30.20190903 \
  /nix/store/sy1kdmpfy5llwz6812nvsnlrc69jmczi-pmccabe-2.6 \
  /nix/store/swq2h18iqb8wq9rci7k9xx6pcw4g4znn-usb-modeswitch-2.6.2 \
  /nix/store/8j6m36hgsmqd4xwcvzrpmv79yyiavmnq-davmail-7.1.0 \
  /nix/store/rds4b1x60ix8q645id33qh90wr2xj525-dupd-1.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/77i27xz1n86mjxx6vnl30b1bi97x0rzm-dupd-1.7.3 \
  /nix/store/rl4xbj5slr267q843qq3h897k6z9jx25-minicom-2.11.1 \
  /nix/store/ry93wrwd9m9kwg3iwk3ibcb7sj234kxd-pmccabe-2.6 \
  /nix/store/k5lksixd7pzm66nqzv9daph9zn5yjzj6-redoflacs-0.30.20190903 \
  /nix/store/9v9rckn4zd22xgn32wjkmvn1d7nw1xl9-dynamic-colors-0.2.5 \
  /nix/store/mk65rnawdawbw6yyhw6qs00n8yjhn7x0-jpm-1.2.0 \
  /nix/store/szfsnw4prpqx0b2vdgwqzabl6yjj8bkz-davmail-7.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- dynamic-colors
- dupd
- minicom
- jpm
- pmccabe
- optar
- redoflacs
- pulseaudio-ctl
- usb-modeswitch
- usb-modeswitch-data
- snipes
- davmail

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- dynamic-colors
- dupd
- minicom
- jpm
- pmccabe
- optar
- redoflacs
- pulseaudio-ctl
- usb-modeswitch
- usb-modeswitch-data
- snipes
- davmail

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- davmail
- dupd
- dynamic-colors
- jpm
- minicom
- pmccabe
- redoflacs
