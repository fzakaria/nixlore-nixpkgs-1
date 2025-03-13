From: "Mahyar Mirrashed" <mah.mirr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore: add mahyarmirrashed to list of infisical package maintainers
Date: Thu, 13 Mar 2025 05:27:36 +0000
Message-ID: <389433.patch.c5267b493904@nixpkgs.nixlore.dev>
In-Reply-To: <389433@nixpkgs.nixlore.dev>
References: <389433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389433/commits/c5267b49390488af8d0b453f774dbba5598bd757
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 maintainers/team-list.nix       | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9dbf101a9117..836a05d2ade8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14304,6 +14304,12 @@
       }
     ];
   };
+  mahyarmirrashed = {
+    email = "mah.mirr@gmail.com";
+    github = "mahyarmirrashed";
+    githubId = 59240843;
+    name = "Mahyar Mirrashed";
+  };
   majesticmullet = {
     email = "hoccthomas@gmail.com.au";
     github = "MajesticMullet";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 41527ec6f1c0..060b633c5d59 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -548,7 +548,10 @@ with lib.maintainers;
   };
 
   infisical = {
-    members = [ akhilmhdh ];
+    members = [
+      akhilmhdh
+      mahyarmirrashed
+    ];
     scope = "Maintain Infisical";
     shortName = "Infisical";
   };
