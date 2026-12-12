From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.unstructured: 0.18.31 -> 0.27.39
Date: Sat, 12 Dec 2026 18:10:32 +0000
Message-ID: <601445.c7657153928@nixpkgs.nixlore.dev>
In-Reply-To: <601445@nixpkgs.nixlore.dev>
References: <601445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601445#issuecomment-7657153928
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review rev HEAD`
Commit: `b289616d015886c7bbc8425fa6f485bad6d64a72`

---
### `x86_64-linux`

  ✅ 3 packages built:

- python314Packages.unstructured
- python313Packages.unstructured
- unstructured-api

`open-webui` is unfree, so nixpkgs-review skips it. Built separately with `NIXPKGS_ALLOW_UNFREE=1`: ✅

The test suite now runs on both Python versions: 4485 passed, 86 skipped.

Assisted by Claude Code (Claude Opus 5.5).
