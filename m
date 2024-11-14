From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pingvin-share: 1.1.3 -> 1.2.4
Date: Thu, 14 Nov 2024 19:36:59 +0000
Message-ID: <354105.c2477258487@nixpkgs.nixlore.dev>
In-Reply-To: <354105@nixpkgs.nixlore.dev>
References: <354105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354105#issuecomment-2477258487
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354105`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- pingvin-share.backend
- pingvin-share.frontend

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- pingvin-share.backend
- pingvin-share.frontend

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- pingvin-share.backend

  :white_check_mark: 1 package built:

- pingvin-share.frontend

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- pingvin-share.backend
- pingvin-share.frontend

Looks like a dependency fails for x86, prisma-engines -> prisma -> pingvin-share-backend. So, not this PR's doing.
