From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.9.0 -> 2.9.1
Date: Tue, 21 Jan 2025 22:39:46 +0000
Message-ID: <375655.c2605885687@nixpkgs.nixlore.dev>
In-Reply-To: <375655@nixpkgs.nixlore.dev>
References: <375655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375655#issuecomment-2605885687
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375655`

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- caddy
- styx
- styx.lib
- styx.themes

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- caddy
- styx
- styx.lib
- styx.themes

EDIT:

the original PR author has been out of reach for ~2 weeks so im taking over this update

nixos test also passes `nom-build -A nixosTests.caddy`

cc'ing @NickCao for merging
