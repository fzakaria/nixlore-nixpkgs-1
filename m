From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwtinfo: 0.7.0 -> 0.8.0
Date: Fri, 11 Dec 2026 14:28:34 +0000
Message-ID: <600836.patch.0fd39e61f62d@nixpkgs.nixlore.dev>
In-Reply-To: <600836@nixpkgs.nixlore.dev>
References: <600836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600836/commits/0fd39e61f62d4b33c008cb14d6274cc1c2598752
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwtinfo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jw/jwtinfo/package.nix b/pkgs/by-name/jw/jwtinfo/package.nix
index 555853ed0b5e..a8f4d9310795 100644
--- a/pkgs/by-name/jw/jwtinfo/package.nix
+++ b/pkgs/by-name/jw/jwtinfo/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jwtinfo";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "lmammino";
     repo = "jwtinfo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vtlYQdvLpxdN4WyBY4oQUaIZmTyE1GFGIIiho9IvTi8=";
+    hash = "sha256-uWDc/VlCpPYbLQSMKFg4yySlyvAH6hrXrBt07Hk6LxA=";
   };
 
-  cargoHash = "sha256-ydocnud3f9Cxd7qsYjeyNS7hv0g2Qry84IOw/dqemHY=";
+  cargoHash = "sha256-+TgVynvAVSACV/SjLEW+4VnbFvC5xzluKUCYG4PdC1k=";
 
   meta = {
     description = "Command-line tool to get information about JWTs";
