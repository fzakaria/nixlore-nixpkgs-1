From: "Alexander Sharov" <kvendingoldo@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] feat: update tenv derivation
Date: Sun, 19 May 2024 12:58:00 +0000
Message-ID: <312885.patch.5d3505e30237@nixpkgs.nixlore.dev>
In-Reply-To: <312885@nixpkgs.nixlore.dev>
References: <312885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312885/commits/5d3505e30237f2463a51944759dca0ca752b8081
X-GitHub-Login: kvendingoldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 12 ++++++++++++
 pkgs/by-name/te/tenv/package.nix |  4 ++--
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 87d26007c494..37ce3c807751 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11142,6 +11142,12 @@
     githubId = 15742918;
     name = "Sergey Kuznetsov";
   };
+  kvendingoldo = {
+    email = "kvendingoldo@gmail.com";
+    github = "kvendingoldo";
+    githubId = 11614750;
+    name = "Alexander Sharov";
+  };
   kwohlfahrt = {
     email = "kai.wohlfahrt@gmail.com";
     github = "kwohlfahrt";
@@ -14732,6 +14738,12 @@
     githubId = 6930756;
     name = "Nicolas Mattia";
   };
+  nmishin = {
+    email = "sanduku.default@gmail.com";
+    github = "Nmishin";
+    githubId = 4242897;
+    name = "Nikolai Mishin";
+  };
   noaccos = {
     name = "Francesco Noacco";
     email = "francesco.noacco2000@gmail.com";
diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
index 78ec93cc5d4e..6c8882d550e9 100644
--- a/pkgs/by-name/te/tenv/package.nix
+++ b/pkgs/by-name/te/tenv/package.nix
@@ -38,9 +38,9 @@ buildGoModule rec {
 
   meta = {
     changelog = "https://github.com/tofuutils/tenv/releases/tag/v${version}";
-    description = "A version manager for OpenTofu, Terraform and Terragrunt written in Go";
+    description = "OpenTofu, Terraform, Terragrunt and Atmos version manager written in Go.";
     homepage = "https://github.com/tofuutils/tenv";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ rmgpinto ];
+    maintainers = with lib.maintainers; [ rmgpinto nmishin kvendingoldo ];
   };
 }
