From: "Ngoc Nguyen" <ngoc@kotozna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maccy: add myself as maintainer
Date: Sat, 14 Dec 2024 17:21:10 +0000
Message-ID: <365215.patch.948991e084f3@nixpkgs.nixlore.dev>
In-Reply-To: <365215@nixpkgs.nixlore.dev>
References: <365215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365215/commits/948991e084f3ada450fc693350d8a2d0b590117e
X-GitHub-Login: baongoc124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maccy/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maccy/package.nix b/pkgs/by-name/ma/maccy/package.nix
index acb9d4ff260c..feee61c5220a 100644
--- a/pkgs/by-name/ma/maccy/package.nix
+++ b/pkgs/by-name/ma/maccy/package.nix
@@ -32,7 +32,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://maccy.app";
     license = licenses.mit;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ emilytrau ];
+    maintainers = with maintainers; [
+      emilytrau
+      baongoc124
+    ];
     platforms = platforms.darwin;
   };
 })
