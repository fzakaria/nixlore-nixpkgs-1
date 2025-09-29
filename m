From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Mon, 29 Sep 2025 02:51:29 +0000
Message-ID: <419593.c3344666724@nixpkgs.nixlore.dev>
In-Reply-To: <419593@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#issuecomment-3344666724
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419593`
Commit: [`fe8be8053682aad34834fff150d38047bd7f3105`](https://github.com/NixOS/nixpkgs/commit/fe8be8053682aad34834fff150d38047bd7f3105) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe8be8053682aad34834fff150d38047bd7f3105..pull/419593/head))
Merge: [`a15ac189b215c724a9ff0768cc847996325d4218`](https://github.com/NixOS/nixpkgs/commit/a15ac189b215c724a9ff0768cc847996325d4218)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/18084076691

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419593-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/xc6zngqpiy1wxy11qxypw0yl4z1dxqnc-python3.12-plover-5.0.0.dev2 \
  /nix/store/v4asn78qlzxym7hnc3hzcdq7msam23lq-python3.12-plover-5.0.0.dev2-dist \
  /nix/store/x2jbqpkpxp1q1pmplpjjifzzzijvkmx6-python3.12-plover-stroke-1.1.0 \
  /nix/store/by2br2k09d46cnk96xrf96y313bhya59-python3.12-plover-stroke-1.1.0-dist \
  /nix/store/0ki0fsgrswclbwc8zj6mqnmcz060gsz8-python3.12-plover-4.0.2 \
  /nix/store/6mlmjb0n8krr3iwr7hgvc31dch7xx9kn-python3.12-plover-4.0.2-dist \
  /nix/store/kfb28nqkcgfmp7djcvd362idr7pvnjsp-python3.12-rtf-tokenize-1.0.0 \
  /nix/store/mzv69f6hlcvbnbdg3n602064pf1p62n9-python3.12-rtf-tokenize-1.0.0-dist \
  /nix/store/kzrn6hv5blj61yqz0rplf44y1m1vn118-python3.13-plover-5.0.0.dev2 \
  /nix/store/3108jqnprx97cg90qkvsr4f8mnccs6cb-python3.13-plover-5.0.0.dev2-dist \
  /nix/store/d8b0h77msv8hjk0dyb2frwavjaa2mlrg-python3.13-plover-stroke-1.1.0 \
  /nix/store/vb96jaxxkyzd62glrh520ccfbp5clh4a-python3.13-plover-stroke-1.1.0-dist \
  /nix/store/3ya2z8xgp0gm6kpqqaf8ba0w8j2m1qv7-python3.13-plover-4.0.2 \
  /nix/store/5k3z61l1sgylq225wggpihy8d2swm80f-python3.13-plover-4.0.2-dist \
  /nix/store/h21c3w5y8r6nsznaifs9g4aycpxmbfdp-python3.13-rtf-tokenize-1.0.0 \
  /nix/store/pcq861g4dsssrvz88238yz4pp3lxawnl-python3.13-rtf-tokenize-1.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-419593-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/m4ajvs6qycf14b03sfzprnfh00fa1kzi-python3.12-plover-4.0.2 \
  /nix/store/aaijx6pwym6qdin7v9rla5l6wqiy91sd-python3.12-plover-5.0.0.dev2 \
  /nix/store/4piaqm9sr9axzqfwmi8zm2ix2yx1rngs-python3.12-plover-5.0.0.dev2-dist \
  /nix/store/mdmc3rq04mkl1iw466yj613k1rfmxsk4-python3.12-plover-stroke-1.1.0 \
  /nix/store/z3r75iqqpg5kymgp8lbbl8hxj5dak9c2-python3.12-plover-stroke-1.1.0-dist \
  /nix/store/df0hxqk8pl6k99px29w822dr04l521my-python3.12-plover-4.0.2-dist \
  /nix/store/kamhqzhi0hiiz9m75s61p11iiayvpxxw-python3.12-rtf-tokenize-1.0.0 \
  /nix/store/9ccs4bh2b6p4l2vr4zp24f0144iw4zfq-python3.12-rtf-tokenize-1.0.0-dist \
  /nix/store/ayba16xfsm6wrbmi0mnrxwl1pcz582sz-python3.13-plover-4.0.2 \
  /nix/store/fk4dmf1rq6563hhn68ppn0lql4659wjk-python3.13-plover-5.0.0.dev2 \
  /nix/store/c9v9z1q75mz056ms7bmaz6srhcx8c4ah-python3.13-plover-5.0.0.dev2-dist \
  /nix/store/jclr5w2kb1byb00606d3zwpfsfgbxxa5-python3.13-plover-stroke-1.1.0 \
  /nix/store/83wg8r4y0318a3g256ng0xkminbk0fjr-python3.13-plover-stroke-1.1.0-dist \
  /nix/store/86iz9v6bps53sz2zc29z7kssc5pmvkln-python3.13-plover-4.0.2-dist \
  /nix/store/nm19vgnjlhm6c662fy2j7h2y10rxx4vy-python3.13-rtf-tokenize-1.0.0 \
  /nix/store/dgnalwxs4nhj4gdr1yxyps2qsz8d7inp-python3.13-rtf-tokenize-1.0.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419593-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/q055sgwpfv2rimz307aaw05hdnw0pd75-python3.12-plover-stroke-1.1.0 \
  /nix/store/igi1gwcrjw0b1n7sl0crwx3c17biv2h2-python3.12-plover-stroke-1.1.0-dist \
  /nix/store/kp9b56a9gqyz1s9a4kxpgvngl5i4hsyq-python3.12-rtf-tokenize-1.0.0 \
  /nix/store/xaxm8yyh3sz4spq037ldpfn5fj4ximdp-python3.12-rtf-tokenize-1.0.0-dist \
  /nix/store/ql4l7crix563g5gdvxld83sd891g5p24-python3.13-plover-stroke-1.1.0 \
  /nix/store/9adyakfkvzan35j11n1091ikkqclh7zh-python3.13-plover-stroke-1.1.0-dist \
  /nix/store/ccgs6v3cxgmgbx66ipdcv6qf6rk7j7ni-python3.13-rtf-tokenize-1.0.0 \
  /nix/store/r9bfa89bdwphyysr9jqzr3pb6idng77y-python3.13-rtf-tokenize-1.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-419593-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/kbk0fhimjnl33nfgjn81hic7bzpr4cjn-python3.12-plover-stroke-1.1.0 \
  /nix/store/gkdq601qa6pqn06fzms32f4dj0c75v4h-python3.12-plover-stroke-1.1.0-dist \
  /nix/store/4p1vn0fhx29gpij2z3p4w699zgkmxix8-python3.12-rtf-tokenize-1.0.0 \
  /nix/store/ysdd3j7wrdprx3r5h4jwzaar5lhcm7v9-python3.12-rtf-tokenize-1.0.0-dist \
  /nix/store/mjhfaypsv1bqs2ivh59zvljs2hb08ikh-python3.13-plover-stroke-1.1.0 \
  /nix/store/r1xi61z8g7g9zsddkkp6k2q8xwp8i6xs-python3.13-plover-stroke-1.1.0-dist \
  /nix/store/m9pbyksz6j1jz5xx18kqn2acsz59rv35-python3.13-rtf-tokenize-1.0.0 \
  /nix/store/7yh9iy8yqyakir3x1y6i6vnvxipvb0nj-python3.13-rtf-tokenize-1.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python312Packages.plover
- python312Packages.plover-dev
- python312Packages.plover-dev.dist
- python312Packages.plover-stroke
- python312Packages.plover-stroke.dist
- python312Packages.plover.dist
- python312Packages.rtf-tokenize
- python312Packages.rtf-tokenize.dist
- python313Packages.plover
- python313Packages.plover-dev
- python313Packages.plover-dev.dist
- python313Packages.plover-stroke
- python313Packages.plover-stroke.dist
- python313Packages.plover.dist
- python313Packages.rtf-tokenize
- python313Packages.rtf-tokenize.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- python312Packages.plover
- python312Packages.plover-dev
- python312Packages.plover-dev.dist
- python312Packages.plover-stroke
- python312Packages.plover-stroke.dist
- python312Packages.plover.dist
- python312Packages.rtf-tokenize
- python312Packages.rtf-tokenize.dist
- python313Packages.plover
- python313Packages.plover-dev
- python313Packages.plover-dev.dist
- python313Packages.plover-stroke
- python313Packages.plover-stroke.dist
- python313Packages.plover.dist
- python313Packages.rtf-tokenize
- python313Packages.rtf-tokenize.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python312Packages.plover-stroke
- python312Packages.plover-stroke.dist
- python312Packages.rtf-tokenize
- python312Packages.rtf-tokenize.dist
- python313Packages.plover-stroke
- python313Packages.plover-stroke.dist
- python313Packages.rtf-tokenize
- python313Packages.rtf-tokenize.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python312Packages.plover-stroke
- python312Packages.plover-stroke.dist
- python312Packages.rtf-tokenize
- python312Packages.rtf-tokenize.dist
- python313Packages.plover-stroke
- python313Packages.plover-stroke.dist
- python313Packages.rtf-tokenize
- python313Packages.rtf-tokenize.dist
