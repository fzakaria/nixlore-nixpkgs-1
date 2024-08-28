From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uxn: 1.0-unstable-2024-08-12 -> 1.0-unstable-2024-08-25
Date: Wed, 28 Aug 2024 08:07:19 +0000
Message-ID: <337889.patch.4b8fe91f688a@nixpkgs.nixlore.dev>
In-Reply-To: <337889@nixpkgs.nixlore.dev>
References: <337889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337889/commits/4b8fe91f688af649d4f5c2cfd0b217bb40efa630
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ux/uxn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ux/uxn/package.nix b/pkgs/by-name/ux/uxn/package.nix
index 12d0ce05bca7..a8fa5eb51aed 100644
--- a/pkgs/by-name/ux/uxn/package.nix
+++ b/pkgs/by-name/ux/uxn/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uxn";
-  version = "1.0-unstable-2024-08-12";
+  version = "1.0-unstable-2024-08-25";
 
   src = fetchFromSourcehut {
     owner = "~rabbits";
     repo = "uxn";
-    rev = "3a901ed0beeaf5e3268a40779f2944ef99f93774";
-    hash = "sha256-JlDNiKcaZG2OYeiVlIovEIDN/h7ET5d0M83vlHMQQK4=";
+    rev = "6d5e3848bdbd76420b93ca47de148cbf46baf9f6";
+    hash = "sha256-YTDL3NZSjbVqu6aPJBmUmsT3bDX2VUeufXq/Q+jn4Og=";
   };
 
   outputs = [ "out" "projects" ];
