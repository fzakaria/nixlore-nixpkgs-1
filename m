From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s6-rc-man-pages: 0.5.5.0.1 -> 0.5.4.1.2
Date: Mon, 09 Jun 2025 15:08:54 +0000
Message-ID: <415336.patch.27f85a7685bd@nixpkgs.nixlore.dev>
In-Reply-To: <415336@nixpkgs.nixlore.dev>
References: <415336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415336/commits/27f85a7685bd03301d60487d902f45dd86b4b3ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/s6-rc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/skaware-packages/s6-rc/default.nix b/pkgs/development/skaware-packages/s6-rc/default.nix
index 658f1111b305..0e6b9d82ed22 100644
--- a/pkgs/development/skaware-packages/s6-rc/default.nix
+++ b/pkgs/development/skaware-packages/s6-rc/default.nix
@@ -15,7 +15,7 @@ skawarePackages.buildPackage {
 
   manpages = skawarePackages.buildManPages {
     pname = "s6-rc-man-pages";
-    version = "0.5.5.0.1";
+    version = "0.5.4.1.2";
     sha256 = "sha256-Ywke3FG/xhhUd934auDB+iFRDCvy8IJs6IkirP6O/As=";
     description = "mdoc(7) versions of the documentation for the s6-rc service manager";
     maintainers = [ lib.maintainers.qyliss ];
