From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] featherpad: 1.6.1 -> 1.6.2
Date: Tue, 20 May 2025 18:45:27 +0000
Message-ID: <409150.patch.8e53c647e1ea@nixpkgs.nixlore.dev>
In-Reply-To: <409150@nixpkgs.nixlore.dev>
References: <409150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409150/commits/8e53c647e1eaa8165e03dcdae0504d013c3727a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/featherpad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/featherpad/package.nix b/pkgs/by-name/fe/featherpad/package.nix
index 76bb4b510fc1..08b23e25ee54 100644
--- a/pkgs/by-name/fe/featherpad/package.nix
+++ b/pkgs/by-name/fe/featherpad/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "featherpad";
-  version = "1.6.1";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "tsujan";
     repo = "FeatherPad";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-uI/XKBBoKsbABQWvTQbqFLStXFeiJI2u0DA+Injxon0=";
+    hash = "sha256-G47ltOiyNEk/NrFWoXpft/rCJ18t0FTZrc5ReEJL6TU=";
   };
 
   nativeBuildInputs = [
