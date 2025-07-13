From: "Ryan Trimble" <mrtrimble2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix: correct maintainers list formatting in polypane package
Date: Sun, 13 Jul 2025 22:09:48 +0000
Message-ID: <424933.patch.844fcc1fcecc@nixpkgs.nixlore.dev>
In-Reply-To: <424933@nixpkgs.nixlore.dev>
References: <424933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424933/commits/844fcc1fcecc3876b2525f1e4af39a5de29f6a3f
X-GitHub-Login: mrtrimble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polypane/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/polypane/package.nix b/pkgs/by-name/po/polypane/package.nix
index b8f623db2d50..59f368b5404f 100644
--- a/pkgs/by-name/po/polypane/package.nix
+++ b/pkgs/by-name/po/polypane/package.nix
@@ -35,7 +35,7 @@ appimageTools.wrapType2 {
       A desktop browser for web devs. Preview viewports side-by-side, audit accessibility, SEO and performance. Built to boost productivity and streamline building and testing.
     '';
     homepage = "https://polypane.app/";
-    maintainers = with maintainers; [ kilian, mrtrimble ];
+    maintainers = with maintainers; [ kilian mrtrimble ];
     platforms = [ "x86_64-linux" ];
     changelog = "https://polypane.app/docs/changelog/";
     license = licenses.unfree;
