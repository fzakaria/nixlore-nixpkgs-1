From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-personal-names: 0-unstable-2024-09-21 -> 0-unstable-2024-10-14
Date: Mon, 21 Oct 2024 06:44:18 +0000
Message-ID: <350159.patch.19742067f469@nixpkgs.nixlore.dev>
In-Reply-To: <350159@nixpkgs.nixlore.dev>
References: <350159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350159/commits/19742067f4694a18c827aceaebdb0221bb7ab818
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix b/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix
index fb3c430c4597..fe3c0c1ec08f 100644
--- a/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-personal-names";
-  version = "0-unstable-2024-09-21";
+  version = "0-unstable-2024-10-14";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-personal-names";
-    rev = "b61a5af7992d6fcdc82fa08b67b1c9771bbc4449";
-    hash = "sha256-xcfhfO5GIiOVxLfqX3izLHYuSFZCgOlbQE3N3U+HTW4=";
+    rev = "24d783e5b1fe57af571e000861cfc70da173aedb";
+    hash = "sha256-ezx4Am1xuP9SNNBsNC3KwpWghypRU97MCw10/P2LlnY=";
   };
 
   installPhase = ''
