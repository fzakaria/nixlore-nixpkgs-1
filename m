From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] strongswan: 5.9.14 -> 6.0.2
Date: Thu, 11 Sep 2025 22:03:50 +0000
Message-ID: <362302.c3282771436@nixpkgs.nixlore.dev>
In-Reply-To: <362302@nixpkgs.nixlore.dev>
References: <362302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362302#issuecomment-3282771436
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 362302`
Commit: [`dead5643318d848bad58eba1c889b19adfbcdff3`](https://github.com/NixOS/nixpkgs/commit/dead5643318d848bad58eba1c889b19adfbcdff3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dead5643318d848bad58eba1c889b19adfbcdff3..pull/362302/head))
Merge: [`73e46f361c5ef92eddb0d692d7ceb49da629fa95`](https://github.com/NixOS/nixpkgs/commit/73e46f361c5ef92eddb0d692d7ceb49da629fa95)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/17657149332

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- networkmanager-l2tp
- networkmanager-strongswan
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- networkmanager-l2tp
- networkmanager-strongswan
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- strongswan
- strongswanTPM

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- strongswan
- strongswanTPM
