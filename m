From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.jsonrpclib-pelix: 0.4.3.3 -> 0.4.3.4
Date: Sat, 26 Apr 2025 06:19:35 +0000
Message-ID: <397941.c2831895823@nixpkgs.nixlore.dev>
In-Reply-To: <397941@nixpkgs.nixlore.dev>
References: <397941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397941#issuecomment-2831895823
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 397941`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- blockstream-electrs
- electron-cash
- electron-cash.dist
- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist
- python312Packages.jsonrpclib-pelix
- python312Packages.jsonrpclib-pelix.dist
- python313Packages.jsonrpclib-pelix
- python313Packages.jsonrpclib-pelix.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- electron-cash
- electron-cash.dist

  :white_check_mark: 10 packages built:

- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist
- python312Packages.jsonrpclib-pelix
- python312Packages.jsonrpclib-pelix.dist
- python313Packages.jsonrpclib-pelix
- python313Packages.jsonrpclib-pelix.dist

----

**Updated**:

  electron-cash has broken for a while
Build Status for electron-cash.aarch64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/electron-cash.aarch64-darwin
✖ (Failed)  electron-cash-4.4.2  2025-04-23  https://hydra.nixos.org/build/295430572
✖ (Failed)  electron-cash-4.4.2  2025-04-19  https://hydra.nixos.org/build/294731761
✖ (Failed)  electron-cash-4.4.2  2025-04-03  https://hydra.nixos.org/build/293972460
✖ (Failed)  electron-cash-4.4.2  2025-03-23  https://hydra.nixos.org/build/293144984
✖ (Failed)  electron-cash-4.4.2  2025-03-19  https://hydra.nixos.org/build/292851901
✖ (Failed)  electron-cash-4.3.1  2025-03-18  https://hydra.nixos.org/build/292822153
✖ (Failed)  electron-cash-4.3.1  2025-03-13  https://hydra.nixos.org/build/292059459
✖ (Failed)  electron-cash-4.3.1  2025-03-11  https://hydra.nixos.org/build/292014708
✖ (Failed)  electron-cash-4.3.1  2025-02-28  https://hydra.nixos.org/build/291214632
✖ (Failed)  electron-cash-4.3.1  2025-02-23  https://hydra.nixos.org/build/290338147

Links:
🔗 https://hydra.nixos.org/job/nixpkgs/trunk/electron-cash.aarch64-darwin/all (all builds)
🔗 https://hydra.nixos.org/job/nixpkgs/trunk/electron-cash.aarch64-darwin/latest (latest successful build)
🔗 https://hydra.nixos.org/job/nixpkgs/trunk/electron-cash.aarch64-darwin/latest-finished (latest success from a finished eval)

info: showing inputs for the latest success from a finished eval...

input: nixpkgs
type: Git checkout
value: https://github.com/nixos/nixpkgs.git
revision: 53a702e155d4d87cb908524ddb52db36aed98d03
store_path: /nix/store/gkw8l7vpf0swfzssi9pldcmrxb6gm07g-source

input: officialRelease
type: Boolean
value: false
