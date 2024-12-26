From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] antora-ui-default: use correct version naming convention
Date: Thu, 26 Dec 2024 17:39:25 +0000
Message-ID: <368384.patch.fcb64662061a@nixpkgs.nixlore.dev>
In-Reply-To: <368384@nixpkgs.nixlore.dev>
References: <368384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368384/commits/fcb64662061adc87195f122d6a76e588445470a1
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: c5f5cc355f8b ("antora-ui-default: init at 0")
Link: pkgs/README.md
---
 pkgs/by-name/an/antora-ui-default/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antora-ui-default/package.nix b/pkgs/by-name/an/antora-ui-default/package.nix
index 5c7781488fe4..6609ac08a4d8 100644
--- a/pkgs/by-name/an/antora-ui-default/package.nix
+++ b/pkgs/by-name/an/antora-ui-default/package.nix
@@ -13,7 +13,7 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "antora-ui-default";
-  version = "0";
+  version = "0-unstable-2024-09-20";
 
   # The UI bundle is fetched from lib.maintainers.naho's antora-ui-default fork
   # for the following reasons:
