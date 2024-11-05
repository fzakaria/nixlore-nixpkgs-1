From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] invoiceplane: Add changelog
Date: Tue, 05 Nov 2024 09:42:52 +0000
Message-ID: <353783.patch.48a820f96602@nixpkgs.nixlore.dev>
In-Reply-To: <353783@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783/commits/48a820f96602c406b4fb8d8e458fdedb9cd75dce
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invoiceplane/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
index 2543ce763348..cc5a9e365a4f 100644
--- a/pkgs/by-name/in/invoiceplane/package.nix
+++ b/pkgs/by-name/in/invoiceplane/package.nix
@@ -30,8 +30,9 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Self-hosted open source application for managing your invoices, clients and payments";
-    license = lib.licenses.mit;
+    changelog = "https://github.com/InvoicePlane/InvoicePlane/releases/tag/v${version}";
     homepage = "https://www.invoiceplane.com";
+    license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ onny ];
   };
