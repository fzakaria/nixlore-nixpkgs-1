From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: skip test integration/replication-rdbchannel
Date: Sat, 05 Jul 2025 09:15:14 +0000
Message-ID: <422467.c3038581656@nixpkgs.nixlore.dev>
In-Reply-To: <422467@nixpkgs.nixlore.dev>
References: <422467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422467#issuecomment-3038581656
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422467`
Commit: `b819ee2317307ff5d483a43f5ac6d36a33fef6fd`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- discourse
- discourseAllPlugins
- redis

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- redis

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- redis

---

I'm a bit confused... is this marked as broken on aarch64-linux now?

Edit: Not marked broken. But the aarch64-linux package doesn't change, so that's why it didn't rebuild... all good.
