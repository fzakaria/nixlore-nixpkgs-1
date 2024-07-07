From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Successfully backported PRs should have `has: port to stable` applied
Date: Sun, 07 Jul 2024 21:41:28 +0000
Message-ID: <325359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325359
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It's currently not possible to discover PRs that have the backport labels applied but not acted upon.

I propose that the backport bot should apply the `has: port to stable` to PRs it has successfully backported (merge).

This way, any PR that has a backport label but not `has: port to stable` would be in the process of being backported, making the process more transparent.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325359
