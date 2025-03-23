From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] duplicity: disable test_black due to Black version conflict
Date: Sun, 23 Mar 2025 21:25:58 +0000
Message-ID: <392516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392516
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error occurs because the test enforces Black 24.x while Nixpkgs provides 25.1.0. 
This PR disables the failing test using `pytestFlagsArray` to allow the build to succeed until upstream fixes the version requirement.

Closes #392506
Maintainer: @corngood

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392516
base-commit: 52e7332fb03533a4e0b467abcd856d540404c13e
