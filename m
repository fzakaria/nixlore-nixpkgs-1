From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3.pkgs.python3-saml: fix more expired tests
Date: Fri, 20 Oct 2023 17:01:17 +0000
Message-ID: <262342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262342
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has now fixed the tests we were previously disabling ourselves, but in the meantime yet another test has started failing.

(cherry picked from commit 55ebc46e4b962ad2ec56f6be3a306575dddd40a9 from PR #260527)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262342
base-commit: 5e477adbda521e6502d147da67064dc44db9aac0
