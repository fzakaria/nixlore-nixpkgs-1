From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] qimgv: use OpenCV's cxxdev output
Date: Wed, 25 Jun 2025 22:44:12 +0000
Message-ID: <420061.patch.957e47a9e492@nixpkgs.nixlore.dev>
In-Reply-To: <420061@nixpkgs.nixlore.dev>
References: <420061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420061/commits/957e47a9e4927a47d2edbee15b2e5b110f537b32
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit 5859ccdca36c7036b73b5551857a53a7b91b163b)
---
 pkgs/applications/graphics/qimgv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/qimgv/default.nix b/pkgs/applications/graphics/qimgv/default.nix
index 03b78893bf06..0fc80b57d0a9 100644
--- a/pkgs/applications/graphics/qimgv/default.nix
+++ b/pkgs/applications/graphics/qimgv/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     exiv2
     mpv
-    opencv4
+    opencv4.cxxdev
     libsForQt5.qtbase
     libsForQt5.qtimageformats
     libsForQt5.qtsvg
