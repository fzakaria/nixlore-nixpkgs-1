From: "Pascal Dietrich" <pascal.1.dietrich@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Cameo007
Date: Sat, 24 May 2025 08:54:36 +0000
Message-ID: <410447.patch.c5d60b22502a@nixpkgs.nixlore.dev>
In-Reply-To: <410447@nixpkgs.nixlore.dev>
References: <410447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410447/commits/c5d60b22502a8966652cc8cd735eeedb5e88a187
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 20bbc34557d0ecba52df9431ea1c9191128b5c5f)
---
 maintainers/maintainer-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 92a57de384bd..3a5b87a092cd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3996,6 +3996,18 @@
     githubId = 141733;
     name = "Andrew Bruce";
   };
+  Cameo007 = {
+    name = "Pascal Dietrich";
+    email = "pascal.1.dietrich@hotmail.com";
+    matrix = "@cameo007:mintux.de";
+    github = "Cameo007";
+    githubId = 80521473;
+    keys = [
+      {
+        fingerprint = "2D62 24B9 1250 86AF E318 12A0 F1D1 5228 0511 FB91";
+      }
+    ];
+  };
   camerondugan = {
     email = "cameron.dugan@protonmail.com";
     github = "camerondugan";
