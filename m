From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gammastep: 2.0.9 -> 2.0.10
Date: Mon, 24 Mar 2025 11:58:51 +0000
Message-ID: <392691.patch.5c3016aa8318@nixpkgs.nixlore.dev>
In-Reply-To: <392691@nixpkgs.nixlore.dev>
References: <392691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392691/commits/5c3016aa8318ce6f6912b1b6326df9f14c4e814a
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/chinstrap/gammastep/-/compare/v2.0.9...v2.0.10
---
 pkgs/applications/misc/redshift/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 31e866d0e7c5..2a8f7a91b3f9 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -180,13 +180,13 @@ rec {
 
   gammastep = mkRedshift rec {
     pname = "gammastep";
-    version = "2.0.9";
+    version = "2.0.10";
 
     src = fetchFromGitLab {
       owner = "chinstrap";
       repo = pname;
       rev = "v${version}";
-      hash = "sha256-EdVLBBIEjMu+yy9rmcxQf4zdW47spUz5SbBDbhmLjOU=";
+      hash = "sha256-MMqFx5GvEQZfOPx0bxG/ShOYrmDSriOC+WXNSVze2Go=";
     };
 
     meta = redshift.meta // {
