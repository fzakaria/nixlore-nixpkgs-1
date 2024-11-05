From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] invoiceplane: reformat
Date: Tue, 05 Nov 2024 09:42:51 +0000
Message-ID: <353783.patch.34943efbbd34@nixpkgs.nixlore.dev>
In-Reply-To: <353783@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783/commits/34943efbbd34db017dd0982f0b6294279965083a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invoiceplane/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
index c1127718ce33..2543ce763348 100644
--- a/pkgs/by-name/in/invoiceplane/package.nix
+++ b/pkgs/by-name/in/invoiceplane/package.nix
@@ -28,11 +28,11 @@ stdenv.mkDerivation rec {
     inherit (nixosTests) invoiceplane;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Self-hosted open source application for managing your invoices, clients and payments";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     homepage = "https://www.invoiceplane.com";
-    platforms = platforms.all;
-    maintainers = with maintainers; [ onny ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ onny ];
   };
 }
