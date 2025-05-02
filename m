From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crawlTiles: 0.32.1 -> 0.33.0
Date: Fri, 02 May 2025 17:01:36 +0000
Message-ID: <403676.patch.3d849a9f7375@nixpkgs.nixlore.dev>
In-Reply-To: <403676@nixpkgs.nixlore.dev>
References: <403676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403676/commits/3d849a9f73757e28974890062ab66fe342740fc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/crawl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
index 81e8f826e509..11b4fd74bc07 100644
--- a/pkgs/games/crawl/default.nix
+++ b/pkgs/games/crawl/default.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation rec {
   pname = "crawl${lib.optionalString tileMode "-tiles"}";
-  version = "0.32.1";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     owner = "crawl";
     repo = "crawl";
     rev = version;
-    hash = "sha256-jhjFC8+A2dQomMwKZPSiEViXeQpty2Dk9alDcNsLvq0=";
+    hash = "sha256-aMLUHh2LVCztMsywHWz5bEF9mB3oA5iWSBZsK6lLcTk=";
   };
 
   # Patch hard-coded paths and remove force library builds
