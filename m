From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: ime support (fcitx) broken on electron 35 and Niri
Date: Sat, 12 Jul 2025 12:03:47 +0000
Message-ID: <422842.c3065139274@nixpkgs.nixlore.dev>
In-Reply-To: <422842@nixpkgs.nixlore.dev>
References: <422842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422842#issuecomment-3065139274
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this also fixing the following by any chance, i wouold assume so since its then the newer version right or should i open a seperate issue for that?
cannot download electron-v35.7.1-darwin-arm64.zip from any mirror
```
electron-v35.7.1-darwin-arm64.zip> error: cannot download electron-v35.7.1-darwin-arm64.zip from any mirror
error: Cannot build '/nix/store/5b46h1ak0sp3h71qkz61gf0rwy7xxd5w-electron-v35.7.1-darwin-arm64.zip.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/aygb06r27wksgk9rsp3jvd80za9hgxnb-electron-v35.7.1-darwin-arm64.zip
       Last 17 log lines:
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
       For full logs, run:
         nix log /nix/store/5b46h1ak0sp3h71qkz61gf0rwy7xxd5w-electron-v35.7.1-darwin-arm64.zip.drv
error: Cannot build '/nix/store/56r362k747kdlaizzx918ssahvg02sag-electron-35.7.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jmfyfs553dcccfaav20idb0zcnjc180v-electron-35.7.1
error: Cannot build '/nix/store/13bg1bd1qskpr1hpw5alxnm6lm9dhs0m-vesktop-1.5.7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4dxzyf9703bv336vbv41nwnqhaihr0dz-vesktop-1.5.7
error: Cannot build '/nix/store/dhrinyz79135slcgs1fk6gjnn7cy6bf9-vesktop-1.5.7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sbkxp0sfqbh13aikqgpzq16rzkf5p8wd-vesktop-1.5.7
copying path '/nix/store/hjgd3iz911wbr097ybafz2g5dg472axr-Nerdbank.Streams-2.10.66' from 'https://cache.nixos.org'
error: Cannot build '/nix/store/fnz9irdrl7ippqaspfbkn0fyzh7sw28z-darwin-system-25.11.e04a388.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5p8a1lax0q3ncjdi28j3cpfkxg3gm101-darwin-system-25.11.e04a388
```
edit: sorry just found the other issues/PRs which link to the upstream issue
https://github.com/NixOS/nixpkgs/pull/422423
