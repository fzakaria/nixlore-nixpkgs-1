From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cubeb: add myself to maintainers
Date: Sat, 24 May 2025 10:07:42 +0000
Message-ID: <410465.patch.cc37e1f3ad48@nixpkgs.nixlore.dev>
In-Reply-To: <410465@nixpkgs.nixlore.dev>
References: <410465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410465/commits/cc37e1f3ad48cf8c45760f1872a6b2f18e3632ae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit 8600e6b358f42530a0fc0ef25e5a1b788d049d05)
---
 pkgs/by-name/cu/cubeb/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
index f736e87e8290..a85f999bbdcd 100644
--- a/pkgs/by-name/cu/cubeb/package.nix
+++ b/pkgs/by-name/cu/cubeb/package.nix
@@ -64,6 +64,9 @@ stdenv.mkDerivation {
     homepage = "https://github.com/mozilla/cubeb";
     license = licenses.isc;
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ zhaofengli ];
+    maintainers = with maintainers; [
+      zhaofengli
+      marcin-serwin
+    ];
   };
 }
