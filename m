From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-24.11] pcsc-safenet: 10.8.28 -> 10.8.1050
Date: Tue, 17 Dec 2024 13:29:34 +0000
Message-ID: <365903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365903
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot-based backport to `release-24.11`, triggered by a label in #355186.

* [x] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
  * Even as a non-commiter, if you find that it is not acceptable, leave a comment.

Is acceptable because it previously dependend on insecure OpenSSL 1.1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/365903
base-commit: dd2e4ceb31f0cc2883d607651480a6695e3c7db5
