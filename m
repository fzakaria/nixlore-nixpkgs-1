From: "div72" <div72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridcoin-research: 5.4.8.0-hotfix-1 -> 5.4.9.0
Date: Sun, 16 Feb 2025 16:23:27 +0000
Message-ID: <382469.r2619667022@nixpkgs.nixlore.dev>
In-Reply-To: <382469@nixpkgs.nixlore.dev>
References: <382469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382469#pullrequestreview-2619667022
X-GitHub-Login: div72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The test executables seem to make it through to the package (`bin/test_gridcoin` and `bin/test_gridcoin-qt`). Might want to disable them now with `--disable-tests` since they aren't even ran at the moment. (or actually run them with doCheck?)

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382469`

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gridcoin-research

Reviewed-by: div72 <div72@users.noreply.github.com>
