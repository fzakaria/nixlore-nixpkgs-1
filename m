From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport staging-24.11] python312: fix memory exhaustion vulnerability in asyncio.protocols
Date: Sun, 08 Dec 2024 14:18:22 +0000
Message-ID: <363231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363231
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `staging-24.11`, triggered by a label in #362523.

* [x] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
  * Even as a non-commiter, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/363231
base-commit: 36c7e610cab2cc580ba0f4e31a5c5f2b84e35242
