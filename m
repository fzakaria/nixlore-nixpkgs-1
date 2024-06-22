From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sort maintainers list
Date: Sat, 22 Jun 2024 12:12:23 +0000
Message-ID: <321747.patch.27a8cf3bb9ff@nixpkgs.nixlore.dev>
In-Reply-To: <321747@nixpkgs.nixlore.dev>
References: <321747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321747/commits/27a8cf3bb9ff7ff2905a742a30cad118fde99ca8
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 95673c211f41..3627492cc14f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8953,6 +8953,11 @@
     githubId = 3874017;
     name = "Jappie Klooster";
   };
+  jaredmontoya = {
+    name = "Jared Montoya";
+    github = "jaredmontoya";
+    githubId = 49511278;
+  };
   jasoncarr = {
     email = "jcarr250@gmail.com";
     github = "jasoncarr0";
@@ -14003,11 +14008,6 @@
     githubId = 1386642;
     name = "Noah Brenowitz";
   };
-  jaredmontoya = {
-    name = "Jared Montoya";
-    github = "jaredmontoya";
-    githubId = 49511278;
-  };
   nbsp = {
     email = "aoife@enby.space";
     matrix = "@nbsp:enby.space";
