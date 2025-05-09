From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tbb_2021_11_0: fix static builds
Date: Fri, 09 May 2025 18:17:27 +0000
Message-ID: <405670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405670
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nix/issues/13160

This is a backport of https://github.com/uxlfoundation/oneTBB/pull/1248

I had to include this as a manual patch rather than using `fetchpatch` because the patch fails to apply due to whitespace differences.

The patch does successfully apply via `patch --ignore-whitespace` but as far as I can tell there isn't an option to configure `fetchpatch` to similarly ignore whitespace.

- Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405670
base-commit: 3225b228e853d63b86b6a231e8abcfecf03b0cfd
