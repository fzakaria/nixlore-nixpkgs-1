From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplescreenrecorder: 0.4.4-unstable-2025-01-25 -> 0.4.4-unstable-2025-06-14
Date: Sun, 29 Jun 2025 14:18:39 +0000
Message-ID: <421004.patch.617ac44724da@nixpkgs.nixlore.dev>
In-Reply-To: <421004@nixpkgs.nixlore.dev>
References: <421004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421004/commits/617ac44724da5daa2ea7884ae708a2dbef413782
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/simplescreenrecorder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
index e6e8314a21a9..eacd82e1aaa2 100644
--- a/pkgs/applications/video/simplescreenrecorder/default.nix
+++ b/pkgs/applications/video/simplescreenrecorder/default.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation {
   pname = "simplescreenrecorder";
-  version = "0.4.4-unstable-2025-01-25";
+  version = "0.4.4-unstable-2025-06-14";
 
   src = fetchFromGitHub {
     owner = "MaartenBaert";
     repo = "ssr";
-    rev = "c50e83eea53f45eff503af58e6c86d0e928222f3";
-    hash = "sha256-pTgIooEOIYwOrSuXD0L5S7J7IsUIyzRuEX2ZziiIiAM=";
+    rev = "232eac75c56821b4baf025b7dfd7ce737e73f420";
+    hash = "sha256-0PLAHfVIFSv196dcQ83CCvYoKkJFcKKnKB8vISoprCk=";
   };
 
   cmakeFlags = [
