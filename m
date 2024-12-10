From: "embr" <git@liclac.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/dc/dco-check/package.nix
Date: Tue, 10 Dec 2024 21:18:36 +0000
Message-ID: <364039.patch.a9a71e236410@nixpkgs.nixlore.dev>
In-Reply-To: <364039@nixpkgs.nixlore.dev>
References: <364039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364039/commits/a9a71e236410e58407bd2c99bb2d0b3f38b76c78
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
---
 pkgs/by-name/dc/dco-check/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dc/dco-check/package.nix b/pkgs/by-name/dc/dco-check/package.nix
index 5cbb3d2ddd01..1cd20f3be99d 100644
--- a/pkgs/by-name/dc/dco-check/package.nix
+++ b/pkgs/by-name/dc/dco-check/package.nix
@@ -22,11 +22,11 @@ python3.pkgs.buildPythonApplication rec {
   ];
   nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
-  meta = with lib; {
+  meta = {
     description = "Simple DCO check script to be used in any CI";
     homepage = "https://github.com/christophebedard/dco-check";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ embr ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ embr ];
     mainProgram = "dco-check";
   };
 }
