From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-sudachidict: 0-unstable-2024-07-28 -> 0-unstable-2024-10-12
Date: Mon, 21 Oct 2024 06:43:49 +0000
Message-ID: <350158.patch.b58c8efae874@nixpkgs.nixlore.dev>
In-Reply-To: <350158@nixpkgs.nixlore.dev>
References: <350158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350158/commits/b58c8efae874164a5aba08b238d014acd474db44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-sudachidict/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-sudachidict/package.nix b/pkgs/by-name/mo/mozcdic-ut-sudachidict/package.nix
index 2ddb8fe5d2b5..aa3dbaf25fb8 100644
--- a/pkgs/by-name/mo/mozcdic-ut-sudachidict/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-sudachidict/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-sudachidict";
-  version = "0-unstable-2024-07-28";
+  version = "0-unstable-2024-10-12";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-sudachidict";
-    rev = "a754f1fff5fded62cc066aa6be0ab0169059a144";
-    hash = "sha256-WzhWNpqtiG9TtFHEOSbHG1mbb4ak0zCkO13g9ZWqyBE=";
+    rev = "a807010ef3fdc9573a83f41594e9d79b969c3f80";
+    hash = "sha256-AGs/MleR/UMtVUDfxpE9clyD1uaI3SvTGFZInOo8ms0=";
   };
 
   installPhase = ''
