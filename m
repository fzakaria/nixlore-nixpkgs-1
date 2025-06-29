From: "Valentine Briese" <valentinegb@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add valentinegb
Date: Sun, 29 Jun 2025 18:40:43 +0000
Message-ID: <421083.patch.76871b460264@nixpkgs.nixlore.dev>
In-Reply-To: <421083@nixpkgs.nixlore.dev>
References: <421083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421083/commits/76871b4602642e751ecb2f3028ceefdadd9c8112
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bc176bcdb0c3..2fb1abe140b5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26232,6 +26232,19 @@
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
