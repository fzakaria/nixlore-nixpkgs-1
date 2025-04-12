From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cross: add gdb to embedded.buildPackages
Date: Sat, 12 Apr 2025 08:10:34 +0000
Message-ID: <398083.patch.8327de6bb2af@nixpkgs.nixlore.dev>
In-Reply-To: <398083@nixpkgs.nixlore.dev>
References: <398083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398083/commits/8327de6bb2af0199f07ae69f8655a5d555f5e3de
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cross.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 340c8b92f133..06ff72942d4d 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -71,6 +71,7 @@ let
   embedded = {
     buildPackages.binutils = nativePlatforms;
     buildPackages.gcc = nativePlatforms;
+    buildPackages.gdb = nativePlatforms;
     libcCross = nativePlatforms;
   };
 
