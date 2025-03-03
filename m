From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss: 0-unstable-2025-02-08 -> 0-unstable-2025-02-26
Date: Mon, 03 Mar 2025 04:18:23 +0000
Message-ID: <386587.patch.4305ff261e1e@nixpkgs.nixlore.dev>
In-Reply-To: <386587@nixpkgs.nixlore.dev>
References: <386587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386587/commits/4305ff261e1e98475d762a8dfe0a6402f727a897
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tt-rss/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/tt-rss/default.nix b/pkgs/servers/tt-rss/default.nix
index 70d7f32d264b..7196fb61a211 100644
--- a/pkgs/servers/tt-rss/default.nix
+++ b/pkgs/servers/tt-rss/default.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss";
-  version = "0-unstable-2025-02-08";
+  version = "0-unstable-2025-02-26";
 
   src = fetchgit {
     url = "https://git.tt-rss.org/fox/tt-rss.git";
-    rev = "169ff6de341b20803796298d8ffea3ee4c4c4f09";
-    hash = "sha256-gMQSHRSb+p+SBKSN1Y4RLpHBIvq+Zq+/tX+GWktBy1g=";
+    rev = "532570ca17f1120a4bfc07195080e5e6a3c469fd";
+    hash = "sha256-eu0YfIwghuTETsYA3Lrs4LmK95gxxhFUZV/tEZHPo1U=";
   };
 
   installPhase = ''
