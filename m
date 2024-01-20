From: "Morgenkaff" <mail@morgenkaff.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update pkgs/applications/office/nanonote/default.nix
Date: Sat, 20 Jan 2024 11:21:34 +0000
Message-ID: <282307.patch.b3038d46b257@nixpkgs.nixlore.dev>
In-Reply-To: <282307@nixpkgs.nixlore.dev>
References: <282307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282307/commits/b3038d46b2577971448654cf7721d18514f6ead9
X-GitHub-Login: Morgenkaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added ${finalAttrs.version} to download URL

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/office/nanonote/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/nanonote/default.nix b/pkgs/applications/office/nanonote/default.nix
index 4e9bdcb5661b..b9acb6d9ce02 100644
--- a/pkgs/applications/office/nanonote/default.nix
+++ b/pkgs/applications/office/nanonote/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "A minimalist note taking application";
-    downloadPage = "https://github.com/agateau/nanonote";
+    downloadPage = "https://github.com/agateau/nanonote/releases/tag/${finalAttrs.version}";
     homepage = "https://github.com/agateau/nanonote";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ morgenkaff ];
