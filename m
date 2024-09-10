From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] limine: add surfaceflinger as maintainer
Date: Tue, 10 Sep 2024 19:52:02 +0000
Message-ID: <341087.patch.1e85a6ab1655@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087/commits/1e85a6ab16551ed124119645266b04651117dd54
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 14e0c5c8f301..59618561a94b 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation {
     maintainers = [
       maintainers._48cf
       maintainers.phip1611
+      maintainers.surfaceflinger
     ];
   };
 }
