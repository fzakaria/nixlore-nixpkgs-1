From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: init at 2.4.1.
Date: Mon, 30 Jun 2025 23:03:21 +0000
Message-ID: <421298.c3021101979@nixpkgs.nixlore.dev>
In-Reply-To: <421298@nixpkgs.nixlore.dev>
References: <421298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421298#issuecomment-3021101979
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421298`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15985174235

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-421298-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9jzndr1vjbz3x4cixcqkix15k4ib8xm8-blint-2.4.1 \
  /nix/store/gw28k7qxf6hbag1rlagjbdyzl3kz9mdv-blint-2.4.1-dist \
  /nix/store/xw3rr0rf5w8p4xm67nrfbyvr05f046hm-python3.12-ar-1.0.0 \
  /nix/store/777yv9vfb78m3wvq2d9kns0dz6xnsz3g-python3.12-ar-1.0.0-dist \
  /nix/store/pmcyw1kpsmp4msq7c4y32892g4jr5j80-python3.12-custom-json-diff-2.1.6 \
  /nix/store/7q27vps27lgbzmvjj8yyakly28hsfja8-python3.12-custom-json-diff-2.1.6-dist \
  /nix/store/n5v9vi05smnng3xii22zh5kclaa35kk5-python3.12-json-flatten-0.3.1 \
  /nix/store/q2qs5pzgfknn07wm2m1idgh8lq7k3jzc-python3.12-json-flatten-0.3.1-dist \
  /nix/store/sr8pcnrqxddi1la49fg47mcmpp9fhyi5-python3.13-ar-1.0.0 \
  /nix/store/01qfahabgpkkna4biq70am5fy1bn67n6-python3.13-ar-1.0.0-dist \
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
  /nix/store/361vx5ryka1zrvnxrilxkk1qf0q8cr8w-blint-2.4.1 \
  /nix/store/q19aq4rq5jmcxb59pl1sgwgwrx2a3p9j-blint-2.4.1-dist \
  /nix/store/8665sxc0gyrfqn2fdv3cqyds64f2yijx-python3.12-ar-1.0.0 \
  /nix/store/vww64cxi4driac54hv1jbwh35qr7b5m0-python3.12-ar-1.0.0-dist \
  /nix/store/542c9238daydyh2l09mw0yxgwakl0alq-python3.12-custom-json-diff-2.1.6 \
  /nix/store/3xz2wwkbas34iv663pc7841js9y3zrch-python3.12-custom-json-diff-2.1.6-dist \
  /nix/store/7yxa9q9hf9vgi979qx0c9bjpr1d5fs76-python3.12-json-flatten-0.3.1 \
  /nix/store/rw1vrrak7vgsv98nnzhps195fpcljg9l-python3.12-json-flatten-0.3.1-dist \
  /nix/store/6f739gbcgprgqbcx1wgqz2a36gg1y51m-python3.13-ar-1.0.0 \
  /nix/store/q096n4v8454qq4ra6br8bav1m7mpsvzm-python3.13-ar-1.0.0-dist \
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
  /nix/store/awxbqnrsyc2wiav872hss5zxqrqljccy-python3.12-custom-json-diff-2.1.6 \
  /nix/store/lqm0l7012nvk60wqxg1g5phgk6lj1dbv-python3.12-custom-json-diff-2.1.6-dist \
  /nix/store/sb45zczhp7r5cm5fz3ircm1sg0hfymlc-python3.12-json-flatten-0.3.1 \
  /nix/store/9ai40bxb9hf3lvrf7wfa20jyb92bk7y0-python3.12-json-flatten-0.3.1-dist \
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
  /nix/store/dk1m9xbzpl9ilfp76f9g69r8fjrsa13p-python3.12-custom-json-diff-2.1.6 \
  /nix/store/ig5q6imrbfk3m9cnwi1d2mqdlh1z0vj8-python3.12-custom-json-diff-2.1.6-dist \
  /nix/store/4ipzhspag75mfn0bjkkxpyd6j2j2zxly-python3.12-json-flatten-0.3.1 \
  /nix/store/qldbx9kj6i61zgii9ljsf68f3hfjax4x-python3.12-json-flatten-0.3.1-dist \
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

  :x: 6 packages failed to build:

- blint
- blint.dist
- python312Packages.ar
- python312Packages.ar.dist
- python313Packages.ar
- python313Packages.ar.dist

  :white_check_mark: 8 packages built:

- python312Packages.custom-json-diff
- python312Packages.custom-json-diff.dist
- python312Packages.json-flatten
- python312Packages.json-flatten.dist
- python313Packages.custom-json-diff
- python313Packages.custom-json-diff.dist
- python313Packages.json-flatten
- python313Packages.json-flatten.dist

---

Error logs: `x86_64-darwin`

python312Packages.ar
<pre>
simple_archive = PosixPath('test_data/test.a')

    def test_read_binary_ext(simple_archive):
        with simple_archive.open('rb') as f:
            archive = Archive(f)
            file0 = archive.open('long_file_name_test1.bin', 'rb')
>           assert file0.read() == b'\xc3\x28'
E           AssertionError: assert b'\xc3(\n\n\n\n\n\n' == b'\xc3('
E
E             Use -v to get more diff

ar/tests/test_roundtrip.py:58: AssertionError
=========================== short test summary info ============================
FAILED ar/tests/test_roundtrip.py::test_list - AssertionError: assert ['file0.txt',...me_test1.bin'] == ['__.SYMDEF',...me...
FAILED ar/tests/test_roundtrip.py::test_read_content - AssertionError: assert 'ello\n\n\n' == 'ello'
FAILED ar/tests/test_roundtrip.py::test_read_binary - AssertionError: assert b'\xc3(\n\n\n\n\n\n' == b'\xc3('
FAILED ar/tests/test_roundtrip.py::test_read_content_ext - AssertionError: assert 'llo2\n\n' == 'llo2'
FAILED ar/tests/test_roundtrip.py::test_read_binary_ext - AssertionError: assert b'\xc3(\n\n\n\n\n\n' == b'\xc3('
========================= 5 failed, 19 passed in 0.58s =========================</pre>

python313Packages.ar
<pre>
simple_archive = PosixPath('test_data/test.a')

    def test_read_binary_ext(simple_archive):
        with simple_archive.open('rb') as f:
            archive = Archive(f)
            file0 = archive.open('long_file_name_test1.bin', 'rb')
>           assert file0.read() == b'\xc3\x28'
E           AssertionError: assert b'\xc3(\n\n\n\n\n\n' == b'\xc3('
E
E             Use -v to get more diff

ar/tests/test_roundtrip.py:58: AssertionError
=========================== short test summary info ============================
FAILED ar/tests/test_roundtrip.py::test_list - AssertionError: assert ['file0.txt',...me_test1.bin'] == ['__.SYMDEF',...me...
FAILED ar/tests/test_roundtrip.py::test_read_content - AssertionError: assert 'ello\n\n\n' == 'ello'
FAILED ar/tests/test_roundtrip.py::test_read_binary - AssertionError: assert b'\xc3(\n\n\n\n\n\n' == b'\xc3('
FAILED ar/tests/test_roundtrip.py::test_read_content_ext - AssertionError: assert 'llo2\n\n' == 'llo2'
FAILED ar/tests/test_roundtrip.py::test_read_binary_ext - AssertionError: assert b'\xc3(\n\n\n\n\n\n' == b'\xc3('
========================= 5 failed, 19 passed in 0.57s =========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- blint
- blint.dist
- python312Packages.ar
- python312Packages.ar.dist
- python313Packages.ar
- python313Packages.ar.dist

  :white_check_mark: 8 packages built:

- python312Packages.custom-json-diff
- python312Packages.custom-json-diff.dist
- python312Packages.json-flatten
- python312Packages.json-flatten.dist
- python313Packages.custom-json-diff
- python313Packages.custom-json-diff.dist
- python313Packages.json-flatten
- python313Packages.json-flatten.dist

---

Error logs: `aarch64-darwin`

python312Packages.ar
<pre>
simple_archive = PosixPath('test_data/test.a')

    def test_read_binary_ext(simple_archive):
        with simple_archive.open('rb') as f:
            archive = Archive(f)
            file0 = archive.open('long_file_name_test1.bin', 'rb')
>           assert file0.read() == b'\xc3\x28'
E           AssertionError: assert b'\xc3(\n\n\n\n\n\n' == b'\xc3('
E
E             Use -v to get more diff

ar/tests/test_roundtrip.py:58: AssertionError
=========================== short test summary info ============================
FAILED ar/tests/test_roundtrip.py::test_list - AssertionError: assert ['file0.txt',...me_test1.bin'] == ['__.SYMDEF',...me...
FAILED ar/tests/test_roundtrip.py::test_read_content - AssertionError: assert 'ello\n\n\n' == 'ello'
FAILED ar/tests/test_roundtrip.py::test_read_binary - AssertionError: assert b'\xc3(\n\n\n\n\n\n' == b'\xc3('
FAILED ar/tests/test_roundtrip.py::test_read_content_ext - AssertionError: assert 'llo2\n\n' == 'llo2'
FAILED ar/tests/test_roundtrip.py::test_read_binary_ext - AssertionError: assert b'\xc3(\n\n\n\n\n\n' == b'\xc3('
========================= 5 failed, 19 passed in 0.32s =========================</pre>
