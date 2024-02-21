From: "Ethan Turkeltaub" <ethan.turkeltaub@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] maintainers: add ethnt
Date: Wed, 21 Feb 2024 15:07:11 +0000
Message-ID: <290445.patch.f738e11b3306@nixpkgs.nixlore.dev>
In-Reply-To: <290445@nixpkgs.nixlore.dev>
References: <290445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290445/commits/f738e11b3306955e40ac6dad1db97baf1bff73b7
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index eb934d99bc13..8207722e11ee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5917,6 +5917,15 @@
     githubId = 965612;
     name = "York Wong";
   };
+  ethnt = {
+    email = "ethan.turkeltaub@hey.com";
+    github = "ethnt";
+    githubId = 137037;
+    name = "Ethan Turkeltaub";
+    keys = [{
+      fingerprint = "F9C8 B00B 4A57 FA27 1F7A  896B 690F EBBF 6380 166A";
+    }];
+  };
   Etjean = {
     email = "et.jean@outlook.fr";
     github = "Etjean";
