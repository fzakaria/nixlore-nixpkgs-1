From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquibase: 5.0.4 -> 5.0.5
Date: Sat, 12 Dec 2026 17:10:45 +0000
Message-ID: <601427.patch.9159750da383@nixpkgs.nixlore.dev>
In-Reply-To: <601427@nixpkgs.nixlore.dev>
References: <601427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601427/commits/9159750da383984c609916d3e69e1d388ffcbf2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liquibase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liquibase/package.nix b/pkgs/by-name/li/liquibase/package.nix
index ecf6e2d6c29f..2b9d7b4142e4 100644
--- a/pkgs/by-name/li/liquibase/package.nix
+++ b/pkgs/by-name/li/liquibase/package.nix
@@ -27,11 +27,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liquibase";
-  version = "5.0.4";
+  version = "5.0.5";
 
   src = fetchurl {
     url = "https://github.com/liquibase/liquibase/releases/download/v${finalAttrs.version}/liquibase-${finalAttrs.version}.tar.gz";
-    hash = "sha256-uwhjjXDd3Wr4zKbgMxSFdvghS1mWgxsfiGTrNSj0z84=";
+    hash = "sha256-IVy0DRPX2hwDJB79t/u5MdBO3b7rTALFOBdc/hlgemA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
