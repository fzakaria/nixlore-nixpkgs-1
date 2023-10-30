From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "lean-language-server: init at 3.4.0"
Date: Mon, 30 Oct 2023 22:16:56 +0000
Message-ID: <264468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264468
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#185560 because it should use `buildNpmPackage`. See #229475.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264468
base-commit: d56f3b6afb9600a0d0de7d971db46dd123bd5acb
