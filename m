From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runelite: 2.7.2 -> 2.7.3
Date: Tue, 11 Mar 2025 16:56:05 +0000
Message-ID: <389019.patch.f0af0ff9b7f8@nixpkgs.nixlore.dev>
In-Reply-To: <389019@nixpkgs.nixlore.dev>
References: <389019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389019/commits/f0af0ff9b7f87053cc84485c2d0cbb5aa9815c7e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runelite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runelite/package.nix b/pkgs/by-name/ru/runelite/package.nix
index 158cc94fb9ce..c3128c6f508f 100644
--- a/pkgs/by-name/ru/runelite/package.nix
+++ b/pkgs/by-name/ru/runelite/package.nix
@@ -13,13 +13,13 @@
 
 maven.buildMavenPackage rec {
   pname = "runelite";
-  version = "2.7.2";
+  version = "2.7.3";
 
   src = fetchFromGitHub {
     owner = "runelite";
     repo = "launcher";
     rev = version;
-    hash = "sha256-ckeZ/7rACyZ5j+zzC5hv1NaXTi9q/KvOzMPTDd1crHQ=";
+    hash = "sha256-Ft4vLbhPdfeTvUY+B1nMTSToEzCR/DQ42qunk57elCE=";
   };
 
   mvnJdk = jdk17;
