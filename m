From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <motiejusja@wix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add motiejus
Date: Mon, 05 Feb 2024 12:50:38 +0000
Message-ID: <286484.patch.834a68f047d9@nixpkgs.nixlore.dev>
In-Reply-To: <286484@nixpkgs.nixlore.dev>
References: <286484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286484/commits/834a68f047d9c1140441dec6145bc8147d4e1e83
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3d9b794efc8f..c8af12fe7535 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12794,6 +12794,16 @@
     githubId = 10601196;
     name = "Jérémie Ferry";
   };
+  motiejus = {
+    email = "motiejus@jakstys.lt";
+    matrix = "@motiejus:jakstys.lt";
+    github = "motiejus";
+    githubId = 107720;
+    name = "Motiejus Jakštys";
+    keys = [{
+      fingerprint = "5F6B 7A8A 92A2 60A4 3704  9BEB 6F13 3A0C 1C28 48D7";
+    }];
+  };
   mounium = {
     email = "muoniurn@gmail.com";
     github = "Mounium";
