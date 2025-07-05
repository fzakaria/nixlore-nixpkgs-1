From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Sat, 05 Jul 2025 12:23:56 +0000
Message-ID: <392710.c3038866439@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-3038866439
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if the allocation issues have been fully discussed: [#392710 (comment)](https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2161435680)

Since the linked issue wasn't entirely clear about finding the root cause of this, given that the allocator is changed in the next version anyway and that all passthru tests pass on both linux platforms (see below), I'd say we're good here.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 392710 --package postgresql13Packages.vectorchord.tests --package postgresql14Packages.vectorchord.tests --package postgresql17Packages.vectorchord.tests --package postgresql16Packages.vectorchord.tests --package postgresql15Packages.vectorchord.tests`
Commit: `ab82f5a51158d05d8d713bfc6f4cbec0456f85eb`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- postgresql13Packages.vectorchord.tests.extension
- postgresql14Packages.vectorchord.tests.extension
- postgresql15Packages.vectorchord.tests.extension
- postgresql16Packages.vectorchord.tests.extension
- postgresql17Packages.vectorchord.tests.extension

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- postgresql13Packages.vectorchord.tests.extension
- postgresql14Packages.vectorchord.tests.extension
- postgresql15Packages.vectorchord.tests.extension
- postgresql16Packages.vectorchord.tests.extension
- postgresql17Packages.vectorchord.tests.extension

---
### `x86_64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- postgresql13Packages.vectorchord.tests.extension
- postgresql14Packages.vectorchord.tests.extension
- postgresql15Packages.vectorchord.tests.extension
- postgresql16Packages.vectorchord.tests.extension
- postgresql17Packages.vectorchord.tests.extension

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- postgresql13Packages.vectorchord.tests.extension
- postgresql14Packages.vectorchord.tests.extension
- postgresql15Packages.vectorchord.tests.extension
- postgresql16Packages.vectorchord.tests.extension
- postgresql17Packages.vectorchord.tests.extension
