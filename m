From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss: 0-unstable-2024-12-22 -> 0-unstable-2025-02-08
Date: Thu, 09 Jan 2025 22:40:01 +0000
Message-ID: <372496.patch.cd656d36a375@nixpkgs.nixlore.dev>
In-Reply-To: <372496@nixpkgs.nixlore.dev>
References: <372496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372496/commits/cd656d36a37543e2b972d42041389a7f4e1af412
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tt-rss/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/tt-rss/default.nix b/pkgs/servers/tt-rss/default.nix
index fb7320fa6aec..70d7f32d264b 100644
--- a/pkgs/servers/tt-rss/default.nix
+++ b/pkgs/servers/tt-rss/default.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss";
-  version = "0-unstable-2024-12-22";
+  version = "0-unstable-2025-02-08";
 
   src = fetchgit {
     url = "https://git.tt-rss.org/fox/tt-rss.git";
-    rev = "fc89d2e6333d6d828f2b07a53be53677caf3d638";
-    hash = "sha256-z+sWplOExqtkWPEBJ+WOb4CPDX1iLj14KwrGSojFp0A=";
+    rev = "169ff6de341b20803796298d8ffea3ee4c4c4f09";
+    hash = "sha256-gMQSHRSb+p+SBKSN1Y4RLpHBIvq+Zq+/tX+GWktBy1g=";
   };
 
   installPhase = ''
