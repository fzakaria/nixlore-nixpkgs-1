From: "Dee Engan" <writing@deeengan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babelstone-han 13.0.3 -> 16.0.2
Date: Tue, 15 Oct 2024 08:15:55 +0000
Message-ID: <348730.patch.c11ccd86353f@nixpkgs.nixlore.dev>
In-Reply-To: <348730@nixpkgs.nixlore.dev>
References: <348730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348730/commits/c11ccd86353ff68459eb38f001ed86a31ed650d7
X-GitHub-Login: deeengan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babelstone-han/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/babelstone-han/package.nix b/pkgs/by-name/ba/babelstone-han/package.nix
index 6dfad42d2086..eccb56c0c450 100644
--- a/pkgs/by-name/ba/babelstone-han/package.nix
+++ b/pkgs/by-name/ba/babelstone-han/package.nix
@@ -2,12 +2,12 @@
 
 stdenvNoCC.mkDerivation {
   pname = "babelstone-han";
-  version = "13.0.3";
+  version = "16.0.2";
 
   src = fetchzip {
     # upstream download links are unversioned, so hash changes
-    url = "https://web.archive.org/web/20200210125314/https://www.babelstone.co.uk/Fonts/Download/BabelStoneHan.zip";
-    hash = "sha256-LLhNtHu2hh5DY2XVSrLuVzzR6OtMdSSHetyA0k1IFs0=";
+    url = "http://web.archive.org/web/20241108030253/https://www.babelstone.co.uk/Fonts/Download/BabelStoneHan.zip";
+    hash = "sha256-mrZkrsTfbOsydo0TVv69o5zW1fLtDDj5QM579o0g13k=";
   };
 
   installPhase = ''
@@ -25,6 +25,6 @@ stdenvNoCC.mkDerivation {
 
     license = licenses.arphicpl;
     platforms = platforms.all;
-    maintainers = with maintainers; [ emily ];
+    maintainers = with maintainers; [ emily deeengan ];
   };
 }
