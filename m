From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quick-lint-js: 2.17.0 -> 2.18.0
Date: Sat, 18 Nov 2023 20:59:52 +0000
Message-ID: <268367.patch.90ccade05b0e@nixpkgs.nixlore.dev>
In-Reply-To: <268367@nixpkgs.nixlore.dev>
References: <268367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268367/commits/90ccade05b0e5d798aafac3fd35ce5efcc8e292b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/quick-lint-js/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/quick-lint-js/default.nix b/pkgs/development/tools/quick-lint-js/default.nix
index 54badbaddc60..23fc7f4d72c9 100644
--- a/pkgs/development/tools/quick-lint-js/default.nix
+++ b/pkgs/development/tools/quick-lint-js/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "quick-lint-js";
-  version = "2.17.0";
+  version = "2.18.0";
 
   src = fetchFromGitHub {
     owner = "quick-lint";
     repo = "quick-lint-js";
     rev = version;
-    sha256 = "sha256-5+Cyw1cLgBkTePNNFoNAF2oHnLQDHr4vHiaZHJrewug=";
+    sha256 = "sha256-/RE9VsN2rUI2HyJuEEK+BaqCQDTjK4ctoHXteF6OqOQ=";
   };
 
   nativeBuildInputs = [ cmake ninja ];
