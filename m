From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastddsgen: 4.0.0 -> 4.0.1
Date: Thu, 12 Sep 2024 13:49:03 +0000
Message-ID: <341385.patch.0f9739557845@nixpkgs.nixlore.dev>
In-Reply-To: <341385@nixpkgs.nixlore.dev>
References: <341385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341385/commits/0f9739557845c46aad9a18bc7fe424eecd0f2074
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eProsima/Fast-DDS-Gen/compare/v4.0.0...v4.0.1
---
 pkgs/development/tools/fastddsgen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/fastddsgen/default.nix b/pkgs/development/tools/fastddsgen/default.nix
index e3f0db515cb1..3a04f6c2fd3d 100644
--- a/pkgs/development/tools/fastddsgen/default.nix
+++ b/pkgs/development/tools/fastddsgen/default.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "fastddsgen";
-  version = "4.0.0";
+  version = "4.0.1";
 
   gradle = gradle_7;
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
     repo = "Fast-DDS-Gen";
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-Gs2O/8AIjpvN55HtA3gEwfBqxNZ3rqpVlJnTwOm4wXM=";
+    hash = "sha256-6kZndC5v/75FKY78jwmMuFXWpWzxZkCesYK4GLYxUY8=";
   };
 
   nativeBuildInputs = [
