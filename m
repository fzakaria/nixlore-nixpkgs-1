From: "Vaci" <vaci@vaci.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Remove meta.sourceProvenance
Date: Thu, 25 Apr 2024 19:04:34 +0000
Message-ID: <306840.patch.2d89a2bcc3ce@nixpkgs.nixlore.dev>
In-Reply-To: <306840@nixpkgs.nixlore.dev>
References: <306840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306840/commits/2d89a2bcc3ce2362b490dedb0ebf017e1a5198fd
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quill-cpp/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/qu/quill-cpp/package.nix b/pkgs/by-name/qu/quill-cpp/package.nix
index 0ddce677dfcd..a95d850a2295 100644
--- a/pkgs/by-name/qu/quill-cpp/package.nix
+++ b/pkgs/by-name/qu/quill-cpp/package.nix
@@ -25,9 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/odygrd/quill";
     license = licenses.mit;
     maintainers = [ maintainers.vaci ];
-    sourceProvenance = [
-      sourceTypes.fromSource
-    ];
   };
 }
 
