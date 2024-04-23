From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/71] libsForQt5.mauikit-imagetools: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:46 +0000
Message-ID: <306172.patch.3318a6dd4eb0@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/3318a6dd4eb095519dc3182328cad9750b1484ef
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/maui/mauikit-imagetools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/maui/mauikit-imagetools.nix b/pkgs/applications/maui/mauikit-imagetools.nix
index 141d1953528a..a83ae99ddd46 100644
--- a/pkgs/applications/maui/mauikit-imagetools.nix
+++ b/pkgs/applications/maui/mauikit-imagetools.nix
@@ -26,7 +26,7 @@ mkDerivation {
     kio
     leptonica
     mauikit
-    opencv
+    (lib.getOutput "cxxdev" opencv)
     qtlocation
     exiv2
     kquickimageedit
