From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "expat: 2.6.4 -> 2.7.0"
Date: Sun, 23 Mar 2025 03:38:28 +0000
Message-ID: <392267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392267
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#390052

Failures with the perl XML-Parser package as tracked by https://github.com/cpan-authors/XML-Parser/issues/104. Looks like upstream won't have a fix soon so let's unblock staging.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392267
base-commit: a0b6cef18bbbf6703ab4a324a5eacfe0335966ae
