From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mesa-gl-headers: 25.0.1 -> 25.1.0
Date: Wed, 07 May 2025 19:04:22 +0000
Message-ID: <405023.patch.97d45fbe20f6@nixpkgs.nixlore.dev>
In-Reply-To: <405023@nixpkgs.nixlore.dev>
References: <405023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405023/commits/97d45fbe20f686984299a3adab86fa8f26c076ad
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No relevant changes.
---
 pkgs/development/libraries/mesa/headers.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/headers.nix b/pkgs/development/libraries/mesa/headers.nix
index e5447aafa3ce..5c8fd735197e 100644
--- a/pkgs/development/libraries/mesa/headers.nix
+++ b/pkgs/development/libraries/mesa/headers.nix
@@ -16,14 +16,14 @@ stdenv.mkDerivation rec {
   pname = "mesa-gl-headers";
 
   # These are a bigger rebuild and don't change often, so keep them separate.
-  version = "25.0.1";
+  version = "25.1.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-9D4d7EEdZysvXDRcmpbyt85Lo64sldNRomp6/HUVORo=";
+    hash = "sha256-UlI+6OMUj5F6uVAw+Mg2wOZrjfdRq73d1qufaXVI/go";
   };
 
   dontBuild = true;
