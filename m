From: "Paul Frische" <61984114+paulfrische@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sokol: unstable-2023-08-04 -> 0-unstable-2024-09-20
Date: Wed, 02 Oct 2024 15:42:35 +0000
Message-ID: <345959.patch.95b61e68854b@nixpkgs.nixlore.dev>
In-Reply-To: <345959@nixpkgs.nixlore.dev>
References: <345959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345959/commits/95b61e68854b4f205dc5a49574d015af6e5abd1a
X-GitHub-Login: paulfrische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/floooh/sokol/blob/38e4c9a516f8808d706343a5c525acfe7007fe67/CHANGELOG.md 28-Aug-2023 (including) and onwards.
---
 pkgs/development/libraries/sokol/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/sokol/default.nix b/pkgs/development/libraries/sokol/default.nix
index b84f42490e33..bfb034cfce6c 100644
--- a/pkgs/development/libraries/sokol/default.nix
+++ b/pkgs/development/libraries/sokol/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "sokol";
-  version = "unstable-2023-08-04";
+  version = "0-unstable-2024-09-20";
 
   src = fetchFromGitHub {
     owner = "floooh";
     repo = "sokol";
-    rev = "47d92ff86298fc96b3b84d93d0ee8c8533d3a2d2";
-    sha256 = "sha256-TsM5wK9a2ectrAY8VnrMPaxCNV3e1yW92SBBCHgs+0k=";
+    rev = "38e4c9a516f8808d706343a5c525acfe7007fe67";
+    sha256 = "sha256-g4JMCbG9is7uBFv6cTBTCmRYfKWMruagtYQjYZnOFn4=";
   };
 
   dontBuild = true;
