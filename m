From: "NilaTheDragon" <nilathedragon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add nilathedragon
Date: Sun, 25 May 2025 15:29:06 +0000
Message-ID: <410827.patch.554ede7eefb1@nixpkgs.nixlore.dev>
In-Reply-To: <410827@nixpkgs.nixlore.dev>
References: <410827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410827/commits/554ede7eefb10674057032e44fb3722e999f8427
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 6 ++++++
 pkgs/by-name/hi/high-tide/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d9731063b760..10f2cd48e71d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17667,6 +17667,12 @@
     github = "nikstur";
     githubId = 61635709;
   };
+  nilathedragon = {
+    email = "nilathedragon@pm.me";
+    name = "Nila The Dragon";
+    github = "nilathedragon";
+    githubId = 43315617;
+  };
   nilp0inter = {
     email = "robertomartinezp@gmail.com";
     github = "nilp0inter";
diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index ff68daa49623..439e050cecf2 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -62,6 +62,7 @@ python3Packages.buildPythonApplication {
     license = with lib.licenses; [ gpl3Plus ];
     mainProgram = "HighTide";
     maintainers = with lib.maintainers; [
+      nilathedragon
       nyabinary
       griffi-gh
     ];
