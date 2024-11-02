From: "Dane Rieber" <danerieber@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mantainers: rename danerieber -> computerdane
Date: Sat, 02 Nov 2024 17:12:58 +0000
Message-ID: <353172.patch.5799b968e3c8@nixpkgs.nixlore.dev>
In-Reply-To: <353172@nixpkgs.nixlore.dev>
References: <353172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353172/commits/5799b968e3c8f3da606f5bca7b4e03c7a147f836
X-GitHub-Login: computerdane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 12 ++++++------
 pkgs/os-specific/linux/universal-pidff/default.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6fd827cd72b9..86ba6402a342 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4368,6 +4368,12 @@
     githubId = 18414241;
     name = "Andreas Erdes";
   };
+  computerdane = {
+    email = "danerieber@gmail.com";
+    github = "computerdane";
+    githubId = 6487079;
+    name = "Dane Rieber";
+  };
   confus = {
     email = "con-f-use@gmx.net";
     github = "con-f-use";
@@ -4766,12 +4772,6 @@
     githubId = 24708079;
     name = "Dan Eads";
   };
-  danerieber = {
-    email = "danerieber@gmail.com";
-    github = "danerieber";
-    githubId = 6487079;
-    name = "Dane Rieber";
-  };
   danid3v = {
     email = "sch220233@spengergasse.at";
     github = "DaniD3v";
diff --git a/pkgs/os-specific/linux/universal-pidff/default.nix b/pkgs/os-specific/linux/universal-pidff/default.nix
index 3325735c279b..e073d5a01ff6 100644
--- a/pkgs/os-specific/linux/universal-pidff/default.nix
+++ b/pkgs/os-specific/linux/universal-pidff/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/JacKeTUs/universal-pidff";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      danerieber
+      computerdane
       racci
     ];
     platforms = lib.platforms.linux;
