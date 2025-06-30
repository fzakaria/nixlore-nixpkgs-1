From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Mon, 30 Jun 2025 18:30:28 +0000
Message-ID: <411635.r2972139853@nixpkgs.nixlore.dev>
In-Reply-To: <411635@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#pullrequestreview-2972139853
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411635 --package sharkey.tests --package sharkey`
Commit: `237e07d4740808782ad01a35c051fb173fa62f25`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sharkey
- sharkey.tests.sharkey

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- sharkey
- sharkey.tests.sharkey

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- sharkey
- sharkey.tests.sharkey

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- sharkey.tests.sharkey

  :white_check_mark: 1 package built:

- sharkey

---

I can't quite say what's going on with x86_64-darwin and/or aarch64-linux, I don't get useful logs, so far.
