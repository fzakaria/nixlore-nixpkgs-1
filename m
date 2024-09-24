From: "Thom" <136716995+thom-cameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] meta block formatting change
Date: Tue, 24 Sep 2024 13:17:34 +0000
Message-ID: <344212.patch.e5e39c4ebda6@nixpkgs.nixlore.dev>
In-Reply-To: <344212@nixpkgs.nixlore.dev>
References: <344212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344212/commits/e5e39c4ebda63f845abafe55e719ebcb7dc42b3d
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/tools/misc/isw/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/isw/default.nix b/pkgs/tools/misc/isw/default.nix
index 6c4bbb98abdf..a97dde5c11f3 100644
--- a/pkgs/tools/misc/isw/default.nix
+++ b/pkgs/tools/misc/isw/default.nix
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-LpKiP7bwiNEUXYvQsUG//wqOwGmg2UD3DA0Gb2h7kMw=";
 
-  meta = with lib; {
-    description = "a simple terminal stopwatch application";
+  meta = {
+    description = "Simple terminal stopwatch application";
     homepage = "https://gitlab.com/thom-cameron/isw";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ thom-cameron ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ thom-cameron ];
   };
 }
