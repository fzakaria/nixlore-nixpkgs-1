From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.starship: 25.2.7-unstable-2025-02-23 -> 25.4.8-unstable-2025-04-09
Date: Sun, 13 Apr 2025 12:52:26 +0000
Message-ID: <398350.patch.7a62b269028e@nixpkgs.nixlore.dev>
In-Reply-To: <398350@nixpkgs.nixlore.dev>
References: <398350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398350/commits/7a62b269028ee23323cfabc56c696e65b9413034
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/starship/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/starship/default.nix b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
index d08ed87232b0..f3cc5e0863c6 100644
--- a/pkgs/by-name/ya/yazi/plugins/starship/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "starship.yazi";
-  version = "25.2.7-unstable-2025-02-23";
+  version = "25.4.8-unstable-2025-04-09";
 
   src = fetchFromGitHub {
     owner = "Rolv-Apneseth";
     repo = "starship.yazi";
-    rev = "6c639b474aabb17f5fecce18a4c97bf90b016512";
-    hash = "sha256-bhLUziCDnF4QDCyysRn7Az35RAy8ibZIVUzoPgyEO1A=";
+    rev = "c0707544f1d526f704dab2da15f379ec90d613c2";
+    hash = "sha256-H8j+9jcdcpPFXVO/XQZL3zq1l5f/WiOm4YUxAMduSRs=";
   };
 
   meta = {
