From: "April John" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] make editorconfig happy
Date: Sun, 17 Mar 2024 16:38:38 +0000
Message-ID: <296697.patch.226f622d872f@nixpkgs.nixlore.dev>
In-Reply-To: <296697@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697/commits/226f622d872fb93cb6806e7796ffa64ca0061ef6
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sharkey/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
index 398059541b6a..4125443de905 100644
--- a/pkgs/by-name/sh/sharkey/package.nix
+++ b/pkgs/by-name/sh/sharkey/package.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postBuild = ''
-    pnpm build --reporter=ndjson 
+    pnpm build --reporter=ndjson
   '';
 
   # this is consistent with other nixpkgs electron packages and upstream, as far as I am aware
@@ -173,12 +173,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = with lib; {
-    description = "An alternate client for Discord with Vencord built-in";
-    homepage = "https://github.com/Vencord/Vesktop";
+    description = "Sharkey description here";
+    homepage = "https://joinsharkey.org";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ getchoo Scrumplex vgskye pluiedev ];
+    maintainers = with maintainers; [ aprl ];
     platforms = [ "x86_64-linux" "aarch64-linux" ];
-    mainProgram = "vesktop";
+    mainProgram = "sharkey";
   };
 })
 
