From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.bump-my-version: remove non-functional test dependencies
Date: Sun, 08 Jun 2025 01:09:58 +0000
Message-ID: <414889.patch.feac2ecd683b@nixpkgs.nixlore.dev>
In-Reply-To: <414889@nixpkgs.nixlore.dev>
References: <414889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414889/commits/feac2ecd683b22500503b17965128606605fabb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bump-my-version/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
index 0ed171908329..c99a71a9723e 100644
--- a/pkgs/development/python-modules/bump-my-version/default.nix
+++ b/pkgs/development/python-modules/bump-my-version/default.nix
@@ -22,8 +22,7 @@
   mercurial,
   gitMinimal,
   freezegun,
-  pre-commit,
-  pytest-cov,
+  pytest-cov-stub,
   pytest-localserver,
   pytest-mock,
   pytestCheckHook,
@@ -70,8 +69,7 @@ buildPythonPackage rec {
     mercurial
     gitMinimal
     freezegun
-    pre-commit
-    pytest-cov
+    pytest-cov-stub
     pytest-localserver
     pytest-mock
     pytestCheckHook
