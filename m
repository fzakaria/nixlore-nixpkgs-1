From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-go: 0-unstable-2025-05-23 -> 0-unstable-2025-06-09
Date: Tue, 10 Jun 2025 02:27:18 +0000
Message-ID: <415461.r2911797191@nixpkgs.nixlore.dev>
In-Reply-To: <415461@nixpkgs.nixlore.dev>
References: <415461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415461#pullrequestreview-2911797191
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `updatedScript` ran successfully, but only because upstream made no changes to `go.mod` and `go.sum` in this update. This might not be the case for future updates.

ref: https://github.com/NixOS/nixpkgs/pull/410902#issuecomment-2951295652

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415461`
Commit: `a297c68c9d6502d9c1340ddbf3465a67792186ee`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- typescript-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- typescript-go

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- typescript-go

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- typescript-go

Reviewed-by: kachick <kachick@users.noreply.github.com>
