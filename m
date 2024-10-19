From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/au/autoraise/package.nix
Date: Sat, 19 Oct 2024 13:22:56 +0000
Message-ID: <349777.patch.b2458f0af030@nixpkgs.nixlore.dev>
In-Reply-To: <349777@nixpkgs.nixlore.dev>
References: <349777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349777/commits/b2458f0af030b33d488023299353ed5278b6208c
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ジムワルド <96021122+zimward@users.noreply.github.com>
---
 pkgs/by-name/au/autoraise/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/autoraise/package.nix b/pkgs/by-name/au/autoraise/package.nix
index 580f2ed46b44..4a1b0623cb3b 100644
--- a/pkgs/by-name/au/autoraise/package.nix
+++ b/pkgs/by-name/au/autoraise/package.nix
@@ -38,12 +38,12 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "AutoRaise (and focus) a window when hovering over it with the mouse";
     homepage = "https://github.com/sbmpost/AutoRaise";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ nickhu ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nickhu ];
     mainProgram = "autoraise";
-    platforms = platforms.darwin;
+    platforms = lib.platforms.darwin;
   };
 }
