From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] ptouch-print: enable build on unix
Date: Tue, 04 Mar 2025 06:11:23 +0000
Message-ID: <386915.patch.61940957267d@nixpkgs.nixlore.dev>
In-Reply-To: <386915@nixpkgs.nixlore.dev>
References: <386915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386915/commits/61940957267d3468aa29dfd3acfecd28ddf44b03
X-GitHub-Login: blue7wings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this on aarch64-darwin with an PT-P710BT

(cherry picked from commit 6b11e89c58f3d6e7992b8666c7fd4f6697506fe7)
---
 pkgs/by-name/pt/ptouch-print/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pt/ptouch-print/package.nix b/pkgs/by-name/pt/ptouch-print/package.nix
index 2a4088e25a1c..562e1ab7ad7e 100644
--- a/pkgs/by-name/pt/ptouch-print/package.nix
+++ b/pkgs/by-name/pt/ptouch-print/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     mainProgram = "ptouch-print";
     maintainers = with maintainers; [ shamilton ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
