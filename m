From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Add myself to the maintainers list
Date: Wed, 07 May 2025 19:46:44 +0000
Message-ID: <405037.patch.f368b782abcd@nixpkgs.nixlore.dev>
In-Reply-To: <405037@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037/commits/f368b782abcd78568518e2481e2730865a4fdcb4
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 58cf591b197f..c13af255c2be 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19959,6 +19959,17 @@
     github = "ppenguin";
     githubId = 17690377;
   };
+  ppentchev = {
+    name = "Peter Pentchev";
+    email = "roam@ringlet.net";
+    github = "ppentchev";
+    githubId = 453114;
+    keys = [
+      {
+        fingerprint = "2EE7 A7A5 17FC 124C F115  C354 651E EFB0 2527 DF13";
+      }
+    ];
+  };
   ppom = {
     name = "ppom";
     email = "ppom@ecomail.fr";
