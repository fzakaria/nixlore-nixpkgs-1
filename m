From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sylk: fix meta.sourceProvenance
Date: Sun, 16 Jun 2024 16:04:39 +0000
Message-ID: <320306.patch.ff50bb47f5e3@nixpkgs.nixlore.dev>
In-Reply-To: <320306@nixpkgs.nixlore.dev>
References: <320306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320306/commits/ff50bb47f5e3904367bc9006ca676efb6363e36f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sylk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/sylk/package.nix b/pkgs/by-name/sy/sylk/package.nix
index 3ea20256e162..ab32ef5463ff 100644
--- a/pkgs/by-name/sy/sylk/package.nix
+++ b/pkgs/by-name/sy/sylk/package.nix
@@ -20,6 +20,6 @@ appimageTools.wrapType2 rec {
     mainProgram = "Sylk";
     maintainers = with lib.maintainers; [ zimbatm ];
     platforms = [ "i386-linux" "x86_64-linux" ];
-    sourceProvenance = lib.sourceTypes.binaryNativeCode;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
