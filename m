From: "botnk" <botnk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Sat, 14 Jun 2025 19:55:23 +0000
Message-ID: <384974.c2973115239@nixpkgs.nixlore.dev>
In-Reply-To: <384974@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#issuecomment-2973115239
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 384974`

Logs: https://github.com/niklaskorz/nixpkgs-review-gha/actions/runs/15655426372

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384974-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://niklaskorz.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niklaskorz.cachix.org-1:w4YXH5QCvCg1LpBbiUxiXMiWmsM8fCqRk1Cw90y9uCQ=
  ' \
  /nix/store/x72ls87ljx7y1yd1vz5s1hxg33yi06c8-radarr-5.25.0.10024 \
  /nix/store/93pn0bslxhjywrfimzs16d6yh0xl88i9-servarr-ffmpeg-5.1.4 \
  /nix/store/h5r7qm9cdpzdx3fikvyfls5lpzvynfqz-servarr-ffmpeg-5.1.4-bin \
  /nix/store/x3qlf248ghcii1d4c0avfj4i1dkwxccr-servarr-ffmpeg-5.1.4-data \
  /nix/store/jk3rhyjc74fhkryb7ffsy7gk5w71f07v-servarr-ffmpeg-5.1.4-dev \
  /nix/store/fpf26cjsqkidfmcbhcfanwkcv5i47qdi-servarr-ffmpeg-5.1.4-doc \
  /nix/store/siyd8cajryyp63p9j4xv70nif9ngcrb0-servarr-ffmpeg-5.1.4-lib \
  /nix/store/d6gxzyw6d1njir0fqrikm4a10ddyfhpk-servarr-ffmpeg-5.1.4-man \
  /nix/store/bw3xwn0cqjxb6ikndlr5l7gyi9d8k7v3-sonarr-4.0.14.2939
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-384974-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://niklaskorz.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niklaskorz.cachix.org-1:w4YXH5QCvCg1LpBbiUxiXMiWmsM8fCqRk1Cw90y9uCQ=
  ' \
  /nix/store/aq362vi8v06wl8dgnzq3r4gkgmcgk3mj-radarr-5.25.0.10024 \
  /nix/store/s873jcnbjra3hai4j19flrsna1brcbnw-servarr-ffmpeg-5.1.4 \
  /nix/store/5vzipxjiadyli59507rjdy962xsjqahi-servarr-ffmpeg-5.1.4-bin \
  /nix/store/i4by2gda3hry2bc18aakacqc6nfblgab-servarr-ffmpeg-5.1.4-data \
  /nix/store/rhcp1kc3gckc2si47w1p62prmk27l8cr-servarr-ffmpeg-5.1.4-dev \
  /nix/store/78j0y4fd0bx5cmw1vzscmxqrblbssl6y-servarr-ffmpeg-5.1.4-doc \
  /nix/store/3waq0zmw1axvxf3crinkccv4844p0kdx-servarr-ffmpeg-5.1.4-lib \
  /nix/store/jnq5dc5jyviw4xnsgqqmhhf12lzgisaa-servarr-ffmpeg-5.1.4-man \
  /nix/store/wnh0ifmvh3zak1bdfaf0z0vcy2dii0nq-sonarr-4.0.14.2939
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-384974-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://niklaskorz.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niklaskorz.cachix.org-1:w4YXH5QCvCg1LpBbiUxiXMiWmsM8fCqRk1Cw90y9uCQ=
  ' \
  /nix/store/b5j82hx986q75czmkb9w1k98wm5wan19-radarr-5.25.0.10024 \
  /nix/store/wp2x0azd44fkkcywq6gnabmv4amnh52v-servarr-ffmpeg-5.1.4 \
  /nix/store/4xv9p55zwvdq99gzz380870gbm44hyql-servarr-ffmpeg-5.1.4-bin \
  /nix/store/glw8k4khivsn188sl2q2v7fii191sw3x-servarr-ffmpeg-5.1.4-data \
  /nix/store/drgyrl2xn0kq8aynkgs411c1s1rrjn3n-servarr-ffmpeg-5.1.4-dev \
  /nix/store/fl59ka5dad7nfq7gys10pnl2aigdmn01-servarr-ffmpeg-5.1.4-doc \
  /nix/store/3l75i469mmiv4vk375k73acbqvg6y926-servarr-ffmpeg-5.1.4-lib \
  /nix/store/3pr87s7wkqfb6gik0n9sa2w0arkj28w6-servarr-ffmpeg-5.1.4-man \
  /nix/store/cffy9pvfa072f3kj5v6brl2zl9djkj9c-sonarr-4.0.14.2939
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-384974-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://niklaskorz.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niklaskorz.cachix.org-1:w4YXH5QCvCg1LpBbiUxiXMiWmsM8fCqRk1Cw90y9uCQ=
  ' \
  /nix/store/8rhxqd9r95m08xcwpv8nxhdy5h380ymk-radarr-5.25.0.10024 \
  /nix/store/d06dikq57z6265mzhggippxdgcgvnaf6-servarr-ffmpeg-5.1.4 \
  /nix/store/lana2ls180lpbd4f0i0pzb0s7ansh6cs-servarr-ffmpeg-5.1.4-bin \
  /nix/store/bky6f6d1h79gqh5yyhwb5h516787scqb-servarr-ffmpeg-5.1.4-data \
  /nix/store/05b7bv2drdm4fmnx8qkgzyhg4x3qfak4-servarr-ffmpeg-5.1.4-dev \
  /nix/store/hkqz10bkh3isaa6pxs0swpp8j3r2hlsb-servarr-ffmpeg-5.1.4-doc \
  /nix/store/20bs0lp3mb5cprys0vrbafmy7brsmq47-servarr-ffmpeg-5.1.4-lib \
  /nix/store/kif2frv23n2qy3qy5ndkw5b3nldlf81v-servarr-ffmpeg-5.1.4-man \
  /nix/store/mzlkl7j0z070fymd6rvyp8ygmhxkjsyh-sonarr-4.0.14.2939
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 9 packages built:

- radarr
- servarr-ffmpeg
- servarr-ffmpeg.bin
- servarr-ffmpeg.data
- servarr-ffmpeg.dev
- servarr-ffmpeg.doc
- servarr-ffmpeg.lib
- servarr-ffmpeg.man
- sonarr

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 9 packages built:

- radarr
- servarr-ffmpeg
- servarr-ffmpeg.bin
- servarr-ffmpeg.data
- servarr-ffmpeg.dev
- servarr-ffmpeg.doc
- servarr-ffmpeg.lib
- servarr-ffmpeg.man
- sonarr

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 9 packages built:

- radarr
- servarr-ffmpeg
- servarr-ffmpeg.bin
- servarr-ffmpeg.data
- servarr-ffmpeg.dev
- servarr-ffmpeg.doc
- servarr-ffmpeg.lib
- servarr-ffmpeg.man
- sonarr

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 9 packages built:

- radarr
- servarr-ffmpeg
- servarr-ffmpeg.bin
- servarr-ffmpeg.data
- servarr-ffmpeg.dev
- servarr-ffmpeg.doc
- servarr-ffmpeg.lib
- servarr-ffmpeg.man
- sonarr
