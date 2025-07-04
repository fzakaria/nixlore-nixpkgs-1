From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: init at 2.4.1.
Date: Fri, 04 Jul 2025 05:55:03 +0000
Message-ID: <421298.c3034627609@nixpkgs.nixlore.dev>
In-Reply-To: <421298@nixpkgs.nixlore.dev>
References: <421298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421298#issuecomment-3034627609
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421298`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16066819374

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-421298-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/d635nynkjby7vwiqmbzhy4rxpzicvlmd-blint-2.4.1 \
  /nix/store/b4n08sz419sxdzj9nnls28vi2l8nqi24-blint-2.4.1-dist \
  /nix/store/diagcla96ic64sz42pnl8rfs6l3zkk6k-python3.12-ar-1.0.0 \
  /nix/store/ijdx8sscmghvmhp2l3w6qid4vv5ixwl3-python3.12-ar-1.0.0-dist \
  /nix/store/pmcyw1kpsmp4msq7c4y32892g4jr5j80-python3.12-custom-json-diff-2.1.6 \
  /nix/store/7q27vps27lgbzmvjj8yyakly28hsfja8-python3.12-custom-json-diff-2.1.6-dist \
  /nix/store/n5v9vi05smnng3xii22zh5kclaa35kk5-python3.12-json-flatten-0.3.1 \
  /nix/store/q2qs5pzgfknn07wm2m1idgh8lq7k3jzc-python3.12-json-flatten-0.3.1-dist \
  /nix/store/drbncdk0dknrxmxjfl95rbjnvg1i597h-python3.13-ar-1.0.0 \
  /nix/store/s57g74avk332yqs3w99cfjgqhjj3rr62-python3.13-ar-1.0.0-dist \
  /nix/store/zifdwjsrr40aizb30kyliw296j6k9saa-python3.13-custom-json-diff-2.1.6 \
  /nix/store/3mlm6v1y42vvifh1jw6q4zgdkr1spsq5-python3.13-custom-json-diff-2.1.6-dist \
  /nix/store/x23flypcaji7nh525v3nwinxbzr013kx-python3.13-json-flatten-0.3.1 \
  /nix/store/av1n4mb1vi6mkbpxs0nnzf10v319bsgd-python3.13-json-flatten-0.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-421298-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m46pr60ds0zy98cj1yjg3svks06zlq2n-blint-2.4.1 \
  /nix/store/sq3zq0h3kf5sfs16hgk12adj76d3bvzp-blint-2.4.1-dist \
  /nix/store/n9x0ynmdnq1cs30qjmzrmajl8fkd8i5d-python3.12-ar-1.0.0 \
  /nix/store/47f02c84jyl2am4syqd2qhgvygrqkpnd-python3.12-ar-1.0.0-dist \
  /nix/store/542c9238daydyh2l09mw0yxgwakl0alq-python3.12-custom-json-diff-2.1.6 \
  /nix/store/3xz2wwkbas34iv663pc7841js9y3zrch-python3.12-custom-json-diff-2.1.6-dist \
  /nix/store/7yxa9q9hf9vgi979qx0c9bjpr1d5fs76-python3.12-json-flatten-0.3.1 \
  /nix/store/rw1vrrak7vgsv98nnzhps195fpcljg9l-python3.12-json-flatten-0.3.1-dist \
  /nix/store/xxra863cg6mrw9hpyb6lmyjn4ck280dz-python3.13-ar-1.0.0 \
  /nix/store/jcj0ypdaaw2kxp3pvvnxmyakfd9sjqw6-python3.13-ar-1.0.0-dist \
  /nix/store/zp8ds62xz4cf0bbkc5khqwgx8l9pjp48-python3.13-custom-json-diff-2.1.6 \
  /nix/store/j05i9xjnz8kshja8bvn78ngvlli4h0nn-python3.13-custom-json-diff-2.1.6-dist \
  /nix/store/2niyidjqsxway1mxg8bjrp6k84gc9gy7-python3.13-json-flatten-0.3.1 \
  /nix/store/lvk478lq4jqab7c1w4xw9afxxr8zy2np-python3.13-json-flatten-0.3.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-421298-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/gj7sci6nf56gpj7kndc1ayhk61xhqjdy-blint-2.4.1 \
  /nix/store/mdanbzwcysrsc0xvjfwi2qhr269ca0hi-blint-2.4.1-dist \
  /nix/store/gmb44gz6cp087kb3cih1w13h5sl3ignm-python3.12-ar-1.0.0 \
  /nix/store/h5qq54049agkyzc71ab2d2xmc64vh8a5-python3.12-ar-1.0.0-dist \
  /nix/store/awxbqnrsyc2wiav872hss5zxqrqljccy-python3.12-custom-json-diff-2.1.6 \
  /nix/store/lqm0l7012nvk60wqxg1g5phgk6lj1dbv-python3.12-custom-json-diff-2.1.6-dist \
  /nix/store/sb45zczhp7r5cm5fz3ircm1sg0hfymlc-python3.12-json-flatten-0.3.1 \
  /nix/store/9ai40bxb9hf3lvrf7wfa20jyb92bk7y0-python3.12-json-flatten-0.3.1-dist \
  /nix/store/y5rxr5hmrvmz97qq1jvv7wlhdh1c8rbk-python3.13-ar-1.0.0 \
  /nix/store/px7p75vdjppzbsmwhif1r3q9p2frf6kn-python3.13-ar-1.0.0-dist \
  /nix/store/kaz9nx0d5m9rhwxjqmwj7v2slhgff1jf-python3.13-custom-json-diff-2.1.6 \
  /nix/store/6z8fd6sgl0l87wzniwka2vccd2i023sf-python3.13-custom-json-diff-2.1.6-dist \
  /nix/store/r5j2697ihm2gmw66bl1kkrsxn30njncg-python3.13-json-flatten-0.3.1 \
  /nix/store/a8sc3yz7cf68n63rkj9vv5hc334y5anh-python3.13-json-flatten-0.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-421298-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/1wyklpiwhl4dsl6hkl02kg75ikaj30da-blint-2.4.1 \
  /nix/store/j2xxp8yngiajj8mvyxxr1nw2xkk83x8a-blint-2.4.1-dist \
  /nix/store/pvx7nwyvx6wly8v8627x8ihg5hk1vk32-python3.12-ar-1.0.0 \
  /nix/store/8xy4iawyn9k7cszf7jw7ihv1rbkyzqjy-python3.12-ar-1.0.0-dist \
  /nix/store/dk1m9xbzpl9ilfp76f9g69r8fjrsa13p-python3.12-custom-json-diff-2.1.6 \
  /nix/store/ig5q6imrbfk3m9cnwi1d2mqdlh1z0vj8-python3.12-custom-json-diff-2.1.6-dist \
  /nix/store/4ipzhspag75mfn0bjkkxpyd6j2j2zxly-python3.12-json-flatten-0.3.1 \
  /nix/store/qldbx9kj6i61zgii9ljsf68f3hfjax4x-python3.12-json-flatten-0.3.1-dist \
  /nix/store/z6hq2n88xjvb4xd7bv0cf08chiclmi2i-python3.13-ar-1.0.0 \
  /nix/store/ajafbsk9qdrmha020k71dg8cdgahjki4-python3.13-ar-1.0.0-dist \
  /nix/store/12c58iisrgn8qnrg20vb1h1hgqq24xdy-python3.13-custom-json-diff-2.1.6 \
  /nix/store/vc8shx4g5p9f6f532dgwchqlzywwzmhk-python3.13-custom-json-diff-2.1.6-dist \
  /nix/store/wlcf42m39gar5b338vik0bmfgz9l8d44-python3.13-json-flatten-0.3.1 \
  /nix/store/2v73ppcqmf1hmh5zg8379gmlh6z0j9y5-python3.13-json-flatten-0.3.1-dist
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 14 packages built:

- blint
- blint.dist
- python312Packages.ar
- python312Packages.ar.dist
- python312Packages.custom-json-diff
- python312Packages.custom-json-diff.dist
- python312Packages.json-flatten
- python312Packages.json-flatten.dist
- python313Packages.ar
- python313Packages.ar.dist
- python313Packages.custom-json-diff
- python313Packages.custom-json-diff.dist
- python313Packages.json-flatten
- python313Packages.json-flatten.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 14 packages built:

- blint
- blint.dist
- python312Packages.ar
- python312Packages.ar.dist
- python312Packages.custom-json-diff
- python312Packages.custom-json-diff.dist
- python312Packages.json-flatten
- python312Packages.json-flatten.dist
- python313Packages.ar
- python313Packages.ar.dist
- python313Packages.custom-json-diff
- python313Packages.custom-json-diff.dist
- python313Packages.json-flatten
- python313Packages.json-flatten.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- blint
- blint.dist
- python312Packages.ar
- python312Packages.ar.dist
- python312Packages.custom-json-diff
- python312Packages.custom-json-diff.dist
- python312Packages.json-flatten
- python312Packages.json-flatten.dist
- python313Packages.ar
- python313Packages.ar.dist
- python313Packages.custom-json-diff
- python313Packages.custom-json-diff.dist
- python313Packages.json-flatten
- python313Packages.json-flatten.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- blint
- blint.dist
- python312Packages.ar
- python312Packages.ar.dist
- python312Packages.custom-json-diff
- python312Packages.custom-json-diff.dist
- python312Packages.json-flatten
- python312Packages.json-flatten.dist
- python313Packages.ar
- python313Packages.ar.dist
- python313Packages.custom-json-diff
- python313Packages.custom-json-diff.dist
- python313Packages.json-flatten
- python313Packages.json-flatten.dist
