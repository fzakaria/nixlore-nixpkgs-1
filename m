From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boring: init at 0.11.4
Date: Tue, 03 Jun 2025 15:55:03 +0000
Message-ID: <413480.r2893110490@nixpkgs.nixlore.dev>
In-Reply-To: <413480@nixpkgs.nixlore.dev>
References: <413480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413480#pullrequestreview-2893110490
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend adding `installCheckPhase` such as `versionCheckHook`.

https://github.com/NixOS/nixpkgs/blob/025a8628bfeb46783d5ac9e588af777e47f058e6/doc/stdenv/passthru.chapter.md?plain=1#L77-L93
https://github.com/NixOS/nixpkgs/blob/025a8628bfeb46783d5ac9e588af777e47f058e6/doc/hooks/versionCheckHook.section.md?plain=1#L1-L39

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413480`
Commit: `0b658169774776703f0a0ddb420f07a5494103c1`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- boring

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- boring

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- boring

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- boring
