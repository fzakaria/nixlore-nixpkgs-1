From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oil: 0.22.0 -> 0.23.0
Date: Mon, 14 Oct 2024 22:09:10 +0000
Message-ID: <348636.patch.145a50ae871f@nixpkgs.nixlore.dev>
In-Reply-To: <348636@nixpkgs.nixlore.dev>
References: <348636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348636/commits/145a50ae871f15589d3dc0c02c86d2f3994d5794
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oi/oil/package.nix b/pkgs/by-name/oi/oil/package.nix
index 3cce7d592fee..19c66aab547b 100644
--- a/pkgs/by-name/oi/oil/package.nix
+++ b/pkgs/by-name/oi/oil/package.nix
@@ -7,11 +7,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "oil";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchurl {
     url = "https://www.oilshell.org/download/oil-${version}.tar.xz";
-    hash = "sha256-RS5/1Ci2hqp1LP65viuU+fz3upqyLgrlcKh83PeCJC4=";
+    hash = "sha256-f9xoDhr7WhEOX4e0uTqNOw874BRsUVxu8aPQGpqtqZw=";
   };
 
   postPatch = ''
