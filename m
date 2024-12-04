From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensoundmeter: 1.3 -> 1.4
Date: Wed, 04 Dec 2024 09:36:06 +0000
Message-ID: <361712.patch.b6b3c31d1aab@nixpkgs.nixlore.dev>
In-Reply-To: <361712@nixpkgs.nixlore.dev>
References: <361712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361712/commits/b6b3c31d1aab659454002afd71aaae3362235796
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensoundmeter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opensoundmeter/package.nix b/pkgs/by-name/op/opensoundmeter/package.nix
index 77c7237f85f5..5b860fde5f46 100644
--- a/pkgs/by-name/op/opensoundmeter/package.nix
+++ b/pkgs/by-name/op/opensoundmeter/package.nix
@@ -4,13 +4,13 @@ let
   inherit (qt5) qmake wrapQtAppsHook qtgraphicaleffects qtquickcontrols2;
 in stdenv.mkDerivation rec {
   pname = "opensoundmeter";
-  version = "1.3";
+  version = "1.4";
 
   src = fetchFromGitHub {
     owner = "psmokotnin";
     repo = "osm";
     rev = "v${version}";
-    hash = "sha256-nRibcEtG6UUTgn7PhSg4IyahMYi5aSPvaEOrAdx6u3o=";
+    hash = "sha256-yFA1bwCv6E7za54FQREuT3nMZhY0lmHSsDz4PIAjarg=";
   };
 
   patches = [ ./build.patch ];
