From: "materus" <materus@podkos.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] obs-studio: remove whitespace
Date: Tue, 21 Nov 2023 17:56:15 +0000
Message-ID: <269008.patch.3e3ae2760626@nixpkgs.nixlore.dev>
In-Reply-To: <269008@nixpkgs.nixlore.dev>
References: <269008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269008/commits/3e3ae27606269b783d873b2bf93aeb66c4f5f92d
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 12566f67332a..c0acd5bd82e6 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -150,7 +150,7 @@ stdenv.mkDerivation rec {
     ];
   in ''
     # Remove libcef before patchelf, otherwise it will fail
-    rm $out/lib/obs-plugins/libcef.so 
+    rm $out/lib/obs-plugins/libcef.so
 
     qtWrapperArgs+=(
       --prefix LD_LIBRARY_PATH : "$out/lib:${lib.makeLibraryPath wrapperLibraries}"
