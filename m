From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supermariowar: 2024-unstable-2025-04-03 -> 2024-unstable-2025-06-18
Date: Mon, 23 Jun 2025 23:15:34 +0000
Message-ID: <419406.patch.dbf79155e604@nixpkgs.nixlore.dev>
In-Reply-To: <419406@nixpkgs.nixlore.dev>
References: <419406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419406/commits/dbf79155e6046e7a80e6c37fe1551ad7cab669de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supermariowar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
index d98c9d6f6909..507b94324f89 100644
--- a/pkgs/by-name/su/supermariowar/package.nix
+++ b/pkgs/by-name/su/supermariowar/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "supermariowar";
-  version = "2024-unstable-2025-04-03";
+  version = "2024-unstable-2025-06-18";
 
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "supermariowar";
-    rev = "c0ed774a2415ad45e72bd6086add2a5cbfc88898";
-    hash = "sha256-vh8SSMxAOG8f9nyJmKUlA8yb+G61Bfc62dhB2eLdo20=";
+    rev = "71383b07b99a52b57be79cf371ab718337365019";
+    hash = "sha256-PjweE8cGAp8V4LY0/6QzLekQ80Q1qbwDiiSzDirA29s=";
     fetchSubmodules = true;
   };
 
