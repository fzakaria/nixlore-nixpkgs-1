From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: 1.5.7 -> 1.5.8
Date: Sun, 13 Jul 2025 14:26:28 +0000
Message-ID: <424828.c3067079370@nixpkgs.nixlore.dev>
In-Reply-To: <424828@nixpkgs.nixlore.dev>
References: <424828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424828#issuecomment-3067079370
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424828`
Commit: `e1c23256ad26eb2a5731b9de141b771d9fc3a37f`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vesktop

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vesktop

Error:

- 
```
$ nix build --file /nix/store/ww5vc4vpvrmb6151153nhzqzap5dfmc9-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/anon/.cache/nixpkgs-review/pr-424828/nixpkgs nixpkgs-overlays=/var/folders/sr/_wdjd08x093cb0c4c1kn5sy40000gn/T/tmpharyyl8o' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/anon/.cache/nixpkgs-review/pr-424828/nixpkgs --argstr nixpkgs-config-path /var/folders/sr/_wdjd08x093cb0c4c1kn5sy40000gn/T/tmpc83t1sd1.nix --argstr attrs-path /Users/anon/.cache/nixpkgs-review/pr-424828/attrs.nix
error: builder for '/nix/store/5b46h1ak0sp3h71qkz61gf0rwy7xxd5w-electron-v35.7.1-darwin-arm64.zip.drv' failed with exit code 1;
       last 17 log lines:
       >
       > trying https://github.com/electron/electron/releases/download/v35.7.1/electron-v35.7.1-darwin-arm64.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download electron-v35.7.1-darwin-arm64.zip from any mirror
       For full logs, run 'nix log /nix/store/5b46h1ak0sp3h71qkz61gf0rwy7xxd5w-electron-v35.7.1-darwin-arm64.zip.drv'.
error: 1 dependencies of derivation '/nix/store/56r362k747kdlaizzx918ssahvg02sag-electron-35.7.1.drv' failed to build
error: builder for '/nix/store/zrcfzl8g7q7cqjviaq00ifhjscvfii0f-electron-v35.7.1-darwin-x64.zip.drv' failed with exit code 1;
       last 17 log lines:
       >
       > trying https://github.com/electron/electron/releases/download/v35.7.1/electron-v35.7.1-darwin-x64.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download electron-v35.7.1-darwin-x64.zip from any mirror
       For full logs, run 'nix log /nix/store/zrcfzl8g7q7cqjviaq00ifhjscvfii0f-electron-v35.7.1-darwin-x64.zip.drv'.
error: 1 dependencies of derivation '/nix/store/jgwsqak2a9aqpd6v3ibffa3mrhhssl2w-electron-35.7.1.drv' failed to build
error: hash mismatch in fixed-output derivation '/nix/store/vjrdzjgd1m175mps1rfmxpyy633wypay-vesktop-pnpm-deps.drv':
        likely URL: (unknown)
         specified: sha256-dZEaw6sJMYl35aSi2RSxkCf/qo+S0z+m8EjsmgxyiAk=
            got:    sha256-7hZkfIN7Q9AgR5HccLWumnhHYXXYUWa038JbfqSxdBI=
error: 2 dependencies of derivation '/nix/store/cq4dqa628nr1w8vl6gyyijb56yfhmgjc-vesktop-1.5.8.drv' failed to build
error: hash mismatch in fixed-output derivation '/nix/store/h433qlwpl7dfbhkc9158yid75n4di97l-vesktop-pnpm-deps.drv':
        likely URL: (unknown)
         specified: sha256-dZEaw6sJMYl35aSi2RSxkCf/qo+S0z+m8EjsmgxyiAk=
            got:    sha256-7hZkfIN7Q9AgR5HccLWumnhHYXXYUWa038JbfqSxdBI=
error: 2 dependencies of derivation '/nix/store/daq1gxg3iqdlp4wq9h5v7w2yz5sq831k-vesktop-1.5.8.drv' failed to build
error: 2 dependencies of derivation '/nix/store/b16cc3jf55xmg99ivpb1qijrfpbpgs8k-review-shell.drv' failed to build
```
