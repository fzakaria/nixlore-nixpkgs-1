From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] redis: 7.2.9 -> 7.2.10
Date: Tue, 08 Jul 2025 16:06:39 +0000
Message-ID: <423450.c3049521196@nixpkgs.nixlore.dev>
In-Reply-To: <423450@nixpkgs.nixlore.dev>
References: <423450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423450#issuecomment-3049521196
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423450 --package redis.tests`
Commit: `e2c961d11d0766751b15186859d279692e452e64`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- redis.tests.redis.keydb
- redis.tests.redis.redis

---
### `aarch64-linux`

  :x: 1 package failed to build:

- redis.tests.redis.keydb

  :white_check_mark: 1 package built:

- redis.tests.redis.redis

---

`keydb` seems to fail to build on aarch64-linux, thus the test can't pass. Not sure whether that's already the case on release-25.05, we should double-check.
