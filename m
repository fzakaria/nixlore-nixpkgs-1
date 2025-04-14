From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] textpieces: 4.1.1-1 -> 4.2.0
Date: Mon, 14 Apr 2025 21:02:37 +0000
Message-ID: <398678.patch.70c6677b3d3b@nixpkgs.nixlore.dev>
In-Reply-To: <398678@nixpkgs.nixlore.dev>
References: <398678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398678/commits/70c6677b3d3b88b1ee33380d7efb24bbae8c9f4b
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/liferooter/textpieces/-/compare/v4.1.1-1..v4.2.0
(cherry picked from commit f4890983c4ba74d440c7ea816e95fbf8d09bfa47)
---
 pkgs/by-name/te/textpieces/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/textpieces/package.nix b/pkgs/by-name/te/textpieces/package.nix
index b500371efa8f..05e083d4517d 100644
--- a/pkgs/by-name/te/textpieces/package.nix
+++ b/pkgs/by-name/te/textpieces/package.nix
@@ -19,18 +19,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "textpieces";
-  version = "4.1.1-1";
+  version = "4.2.0";
 
   src = fetchFromGitLab {
     owner = "liferooter";
     repo = "textpieces";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-+CmlJrND61w1qXSUgIsacBoJcmmf9eLI2GSvDJbXv44=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JFHDPzVRD3HZI9+TBCe92xTcuIPAF/iD8hIiYPgetLc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src;
-    hash = "sha256-fpnXMzQFne/TnRgjWy47nVlcwXFZJG4S+VD+D6bz5iQ=";
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-SMNyPo0y8376wjuZVyu3jMjfPgddEMrqCPvUzsYa0xc=";
   };
 
   nativeBuildInputs = [
