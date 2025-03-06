From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] raptor: mark broken
Date: Thu, 06 Mar 2025 18:09:43 +0000
Message-ID: <387670.patch.24ddc2d2d069@nixpkgs.nixlore.dev>
In-Reply-To: <387670@nixpkgs.nixlore.dev>
References: <387670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387670/commits/24ddc2d2d0697732593469156780a7498876a881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librdf/raptor.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/librdf/raptor.nix b/pkgs/development/libraries/librdf/raptor.nix
index 1225af7f67e4..627d7a43869d 100644
--- a/pkgs/development/libraries/librdf/raptor.nix
+++ b/pkgs/development/libraries/librdf/raptor.nix
@@ -33,5 +33,7 @@ stdenv.mkDerivation rec {
     ];
     maintainers = [ lib.maintainers.marcweber ];
     platforms = lib.platforms.linux;
+    # error: passing argument 2 of 'xmlSetStructuredErrorFunc' from incompatible pointer type [-Wincompatible-pointer-types]
+    broken = true;
   };
 }
