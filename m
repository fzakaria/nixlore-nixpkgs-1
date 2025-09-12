From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Fri, 12 Sep 2025 16:28:50 +0000
Message-ID: <398587.c3285973931@nixpkgs.nixlore.dev>
In-Reply-To: <398587@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-3285973931
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#398587](https://github.com/NixOS/nixpkgs/pull/398587)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 398587 -p firewalld -p firewalld-gui -p nixosTests.firewalld -p nixosTests.firewall-firewalld -p nixosTests.firewall -p nixosTests.firewall-nftables`
Commit: [`57b5ae91c0452fd75c0f0d6d6b43b8c2332af8f4`](https://github.com/NixOS/nixpkgs/commit/57b5ae91c0452fd75c0f0d6d6b43b8c2332af8f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57b5ae91c0452fd75c0f0d6d6b43b8c2332af8f4..pull/398587/head))
Merge: [`f1a4ca69c597171f7e2115abe4f7db50710c22ab`](https://github.com/NixOS/nixpkgs/commit/f1a4ca69c597171f7e2115abe4f7db50710c22ab)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/17675973123

---
### `x86_64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.firewall
- nixosTests.firewall-firewalld
- nixosTests.firewall-nftables
- nixosTests.firewalld

  :white_check_mark: 2 packages built:

- firewalld
- firewalld-gui

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- nixosTests.firewall
- nixosTests.firewall-firewalld
- nixosTests.firewall-nftables
- nixosTests.firewalld

  :white_check_mark: 2 packages built:

- firewalld
- firewalld-gui
