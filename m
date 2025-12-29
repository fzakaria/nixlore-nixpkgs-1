From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nohang: init at 0.2.0, nixos/nohang: init
Date: Mon, 29 Dec 2025 11:30:14 +0000
Message-ID: <409254.c3696266637@nixpkgs.nixlore.dev>
In-Reply-To: <409254@nixpkgs.nixlore.dev>
References: <409254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409254#issuecomment-3696266637
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409254 --additional-package nohang.passthru.tests`
Commit: `12c0a7fc520a5f91f147e62fbae4acc5544639c1`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- nohang
- nohang.passthru.tests.nohang

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nohang.passthru.tests.nohang

  :white_check_mark: 1 package built:

- nohang
