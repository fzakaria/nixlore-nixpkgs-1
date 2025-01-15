From: "Nobody_alias_N" <165517462+Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove with lib;
Date: Wed, 15 Jan 2025 19:43:28 +0000
Message-ID: <374127.patch.e31fde00470e@nixpkgs.nixlore.dev>
In-Reply-To: <374127@nixpkgs.nixlore.dev>
References: <374127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374127/commits/e31fde00470e4e116f70fc1bc6b6d4613144165c
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-file-browser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-file-browser/package.nix b/pkgs/by-name/ro/rofi-file-browser/package.nix
index 9e37bf48e536..3dde3a0bc444 100644
--- a/pkgs/by-name/ro/rofi-file-browser/package.nix
+++ b/pkgs/by-name/ro/rofi-file-browser/package.nix
@@ -43,10 +43,10 @@ stdenv.mkDerivation rec {
 
   dontUseCmakeBuildDir = true;
 
-  meta = with lib; {
+  meta = {
     description = "Use rofi to quickly open files";
     homepage = "https://github.com/marvinkreis/rofi-file-browser-extended";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jluttine ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jluttine ];
   };
 }
