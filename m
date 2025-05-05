From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [24.11]: workflows/keep-sorted: make it fail
Date: Mon, 05 May 2025 19:54:48 +0000
Message-ID: <404463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404463
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport for #404450

The "sort python-packages" commit doesn't need to be backported, none of the new additions to the file were, so the file is still sorted here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404463
base-commit: 01c5cd24cf2302191198ad3170aa68822a1321dd
