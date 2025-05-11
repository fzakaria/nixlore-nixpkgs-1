From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ma: use IA URL for src
Date: Sun, 11 May 2025 21:17:56 +0000
Message-ID: <406271.patch.50375a51b501@nixpkgs.nixlore.dev>
In-Reply-To: <406271@nixpkgs.nixlore.dev>
References: <406271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406271/commits/50375a51b5012bbe3eaf66dbf97c0a0131500f11
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The URL provided by upstream is not stable.
---
 pkgs/by-name/ma/ma/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/ma/package.nix b/pkgs/by-name/ma/ma/package.nix
index 63690ba17a9d..ae70df114fc1 100644
--- a/pkgs/by-name/ma/ma/package.nix
+++ b/pkgs/by-name/ma/ma/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
   version = "11";
 
   src = fetchurl {
-    url = "http://call-with-current-continuation.org/ma/ma.tar.gz";
+    url = "https://web.archive.org/web/20250511210225/http://call-with-current-continuation.org/ma/ma.tar.gz";
     hash = "sha256-1UVxXbN2jSNm13BjyoN3jbKtkO3DUEEHaDOC2Ibbxf4=";
   };
 
