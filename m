From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libliftoff: fix changelog link
Date: Mon, 03 Jun 2024 09:43:13 +0000
Message-ID: <316855.patch.666c37f04dbe@nixpkgs.nixlore.dev>
In-Reply-To: <316855@nixpkgs.nixlore.dev>
References: <316855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316855/commits/666c37f04dbe9677b12461140b7949e1e5886368
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/libraries/libliftoff/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libliftoff/generic.nix b/pkgs/development/libraries/libliftoff/generic.nix
index a9d0c45e2f3d..0f347a6a9b00 100644
--- a/pkgs/development/libraries/libliftoff/generic.nix
+++ b/pkgs/development/libraries/libliftoff/generic.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
       on them, and libliftoff will pick planes for these layers if possible.
     '';
     inherit (finalAttrs.src.meta) homepage;
-    changelog = "https://github.com/emersion/libliftoff/releases/tag/v${finalAttrs.version}";
+    changelog   = "https://gitlab.freedesktop.org/emersion/libliftoff/-/tags/v${finalAttrs.version}";
     license     = lib.licenses.mit;
     platforms   = lib.platforms.linux;
     maintainers = with lib.maintainers; [ primeos Scrumplex ];
