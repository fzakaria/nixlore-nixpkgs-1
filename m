From: "Marco Santonastaso" <marco@santonastaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/59] maintainers: add marnas and conduktorbot
Date: Sat, 10 May 2025 08:36:45 +0000
Message-ID: <405825.patch.c0147bb6cb3a@nixpkgs.nixlore.dev>
In-Reply-To: <405825@nixpkgs.nixlore.dev>
References: <405825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405825/commits/c0147bb6cb3ac847a1f7157dfa564d30661a429c
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 44e4b1111ed0..b6ea2c789921 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4678,6 +4678,12 @@
     githubId = 6487079;
     name = "Dane Rieber";
   };
+  conduktorbot = {
+    email = "automation@conduktor.io";
+    github = "conduktorbot";
+    githubId = 96434751;
+    name = "Conduktor Bot";
+  };
   confus = {
     email = "con-f-use@gmx.net";
     github = "con-f-use";
@@ -14303,6 +14309,12 @@
     githubId = 1709273;
     name = "Robin Hack";
   };
+  marnas = {
+    email = "marco@santonastaso.com";
+    name = "Marco Santonastaso";
+    github = "marnas";
+    githubId = 39352252;
+  };
   marnym = {
     email = "markus@nyman.dev";
     github = "marnym";
