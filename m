From: "Thibault Molleman" <thibaultmol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change to Nextcloud nixpkg description
Date: Tue, 24 Sep 2024 11:56:56 +0000
Message-ID: <344196.patch.b3ad29875f6a@nixpkgs.nixlore.dev>
In-Reply-To: <344196@nixpkgs.nixlore.dev>
References: <344196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344196/commits/b3ad29875f6ac0e01df398a2c23aadb89b2ca64f
X-GitHub-Login: thibaultmol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Desktop sync client for Nextcloud" makes more sense for the description I think
---
 pkgs/applications/networking/nextcloud-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
index 40e1b8f10107..4fd9c7d7dec1 100644
--- a/pkgs/applications/networking/nextcloud-client/default.nix
+++ b/pkgs/applications/networking/nextcloud-client/default.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     changelog = "https://github.com/nextcloud/desktop/releases/tag/v${version}";
-    description = "Nextcloud themed desktop client";
+    description = "Desktop sync client for Nextcloud";
     homepage = "https://nextcloud.com";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ kranzes SuperSandro2000 ];
