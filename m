From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] codeberg-pages: fix binary name for meta.mainProgram
Date: Sun, 07 Jul 2024 16:05:15 +0000
Message-ID: <325298.patch.894279ce0152@nixpkgs.nixlore.dev>
In-Reply-To: <325298@nixpkgs.nixlore.dev>
References: <325298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325298/commits/894279ce0152e9371a9279173fc47c6702afec09
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 .../tools/continuous-integration/codeberg-pages/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/codeberg-pages/default.nix b/pkgs/development/tools/continuous-integration/codeberg-pages/default.nix
index 7ed33a5855f1..3ca23bc475b7 100644
--- a/pkgs/development/tools/continuous-integration/codeberg-pages/default.nix
+++ b/pkgs/development/tools/continuous-integration/codeberg-pages/default.nix
@@ -26,7 +26,7 @@ buildGoModule rec {
   passthru.updateScript = nix-update-script {};
 
   meta = with lib; {
-    mainProgram = "codeberg-pages";
+    mainProgram = "pages";
     maintainers = with maintainers; [ laurent-f1z1 ];
     license = licenses.eupl12;
     homepage = "https://codeberg.org/Codeberg/pages-server";
