From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] vscode-extensions.dart-code.dart-code: 3.61.20230324 -> 3.107.20250303
Date: Tue, 11 Mar 2025 13:11:20 +0000
Message-ID: <388972.patch.cfeef10e8939@nixpkgs.nixlore.dev>
In-Reply-To: <388972@nixpkgs.nixlore.dev>
References: <388972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388972/commits/cfeef10e8939a051a50ec075229b0d41631007ae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c02e5c1a253e..adcf8c6aacfa 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1233,8 +1233,8 @@ let
         mktplcRef = {
           name = "dart-code";
           publisher = "dart-code";
-          version = "3.61.20230324";
-          hash = "sha256-VVQ32heyzLjM5HdeNAK5PwqB1NsSQ9iQJBwJiJXlu+g=";
+          version = "3.107.20250303";
+          hash = "sha256-soeCh6873BzpcSf5RKK2Kmr2wvK1sLKER7mYOIvvsEs=";
         };
 
         meta.license = lib.licenses.mit;
