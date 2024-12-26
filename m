From: "jdev082" <jdev082@jdev.eu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catalyst-browser: 3.9.5 -> 3.9.6
Date: Thu, 26 Dec 2024 18:17:16 +0000
Message-ID: <368388.patch.3001b69c7491@nixpkgs.nixlore.dev>
In-Reply-To: <368388@nixpkgs.nixlore.dev>
References: <368388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368388/commits/3001b69c7491f1e282b65a774cccf0fa1b0c08a5
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: jdev082 <jdev082@jdev.eu.org>
---
 pkgs/by-name/ca/catalyst-browser/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catalyst-browser/package.nix b/pkgs/by-name/ca/catalyst-browser/package.nix
index 9769000f2fff..97c53a44a57c 100644
--- a/pkgs/by-name/ca/catalyst-browser/package.nix
+++ b/pkgs/by-name/ca/catalyst-browser/package.nix
@@ -14,12 +14,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "catalyst-browser";
-  version = "3.9.5";
+  version = "3.9.6";
 
   src = fetchurl {
     url = "https://github.com/CatalystDevOrg/Catalyst/releases/download/v${version}/catalyst-${version}.AppImage";
-    hash = "sha256-7lODV9qbl3gcJ5v/0EiJ2IgGCW7pY6RQFlMzClGt2DU=
-";
+    hash = "sha256-aqEwVykPt6p3HjDAsr7N/+uHnEK5yTUAgCsaT7OmI0w=";
     name = "catalyst-${version}.AppImage";
   };
 
