From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tests.cc-wrapper.default: reduce rebuild amount from `429` to `319`
Date: Sun, 27 Oct 2024 22:39:55 +0000
Message-ID: <351768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351768
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On native the `emulator` is now `execline` which adds `110` more derivations to deps.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351768
base-commit: 67c66d08fe73d98ec006fd7713ef4d0ee500401b
