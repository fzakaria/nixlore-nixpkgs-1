From: "Ryan Trimble" <mrtrimble2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix: restore and format polypane package.nix
Date: Sun, 13 Jul 2025 22:09:50 +0000
Message-ID: <424933.patch.74fc31122713@nixpkgs.nixlore.dev>
In-Reply-To: <424933@nixpkgs.nixlore.dev>
References: <424933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424933/commits/74fc311227138d3d60374ff2aea88dd613a6a396
X-GitHub-Login: mrtrimble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polypane/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/polypane/package.nix b/pkgs/by-name/po/polypane/package.nix
index 59f368b5404f..2333618af30b 100644
--- a/pkgs/by-name/po/polypane/package.nix
+++ b/pkgs/by-name/po/polypane/package.nix
@@ -35,11 +35,14 @@ appimageTools.wrapType2 {
       A desktop browser for web devs. Preview viewports side-by-side, audit accessibility, SEO and performance. Built to boost productivity and streamline building and testing.
     '';
     homepage = "https://polypane.app/";
-    maintainers = with maintainers; [ kilian mrtrimble ];
+    maintainers = with maintainers; [
+      kilian
+      mrtrimble
+    ];
     platforms = [ "x86_64-linux" ];
     changelog = "https://polypane.app/docs/changelog/";
     license = licenses.unfree;
     mainProgram = "polypane";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
-}
\ No newline at end of file
+}
