From: "medv" <mikhail@infused.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ephemeralpg: update homepage
Date: Thu, 18 Jan 2024 08:39:43 +0000
Message-ID: <281728.patch.4eda1f36ba55@nixpkgs.nixlore.dev>
In-Reply-To: <281728@nixpkgs.nixlore.dev>
References: <281728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281728/commits/4eda1f36ba554f1d7b8609ab864ae35c979c3f98
X-GitHub-Login: medv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resumes nixpkgs-update
---
 pkgs/development/tools/database/ephemeralpg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/database/ephemeralpg/default.nix b/pkgs/development/tools/database/ephemeralpg/default.nix
index 0fb3ae81030b..5a0efd1dfee8 100644
--- a/pkgs/development/tools/database/ephemeralpg/default.nix
+++ b/pkgs/development/tools/database/ephemeralpg/default.nix
@@ -3,7 +3,7 @@ stdenv.mkDerivation rec {
   pname = "ephemeralpg";
   version = "3.1";
   src = fetchurl {
-    url = "http://ephemeralpg.org/code/${pname}-${version}.tar.gz";
+    url = "https://eradman.com/ephemeralpg/code/${pname}-${version}.tar.gz";
     sha256 = "1ap22ki8yz6agd0qybcjgs4b9izw1rwwcgpxn3jah2ccfyax34s6";
   };
   nativeBuildInputs = [ makeWrapper ];
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Run tests on an isolated, temporary PostgreSQL database";
     license = licenses.isc;
-    homepage = "http://ephemeralpg.org/";
+    homepage = "https://eradman.com/ephemeralpg/";
     platforms = platforms.all;
-    maintainers = with maintainers; [ hrdinka ];
+    maintainers = with maintainers; [ hrdinka medv ];
   };
 }
