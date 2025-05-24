From: "Valentine Briese" <valentinegb@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add valentinegb
Date: Sat, 24 May 2025 01:58:48 +0000
Message-ID: <410377.patch.6b4faf39813e@nixpkgs.nixlore.dev>
In-Reply-To: <410377@nixpkgs.nixlore.dev>
References: <410377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410377/commits/6b4faf39813ec182f68c85a3d886757fb96c45c6
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2867ce402dc6..847c9869b474 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25785,6 +25785,19 @@
     githubId = 10956211;
     name = "Valerio Besozzi";
   };
+  valentinegb = {
+    name = "Valentine Briese";
+
+    email = "valentinegb@icloud.com";
+    github = "valentinegb";
+    githubId = 35977727;
+
+    keys = [
+      {
+        fingerprint = "5F94 504D C611 FC4E 40AB  E6DE 9538 CFC6 8507 210B";
+      }
+    ];
+  };
   valeriangalliat = {
     email = "val@codejam.info";
     github = "valeriangalliat";
