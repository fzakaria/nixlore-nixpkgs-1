From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minixml: 3.3.1 -> 4.0.3
Date: Mon, 25 Mar 2024 05:54:05 +0000
Message-ID: <298852.patch.80d2500bb1d9@nixpkgs.nixlore.dev>
In-Reply-To: <298852@nixpkgs.nixlore.dev>
References: <298852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298852/commits/80d2500bb1d927a24ad44512b02a7567c9883df0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/minixml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/minixml/default.nix b/pkgs/development/libraries/minixml/default.nix
index 1c9a4ab110b4..7fc28710945c 100644
--- a/pkgs/development/libraries/minixml/default.nix
+++ b/pkgs/development/libraries/minixml/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mxml";
-  version = "3.3.1";
+  version = "4.0.3";
 
   src = fetchFromGitHub {
     owner = "michaelrsweet";
     repo = "mxml";
     rev = "v${version}";
-    sha256 = "sha256-l7GUA+vlSECi/72eU3Y9COpGtLTRh3vYcHUi+uRkCn8=";
+    sha256 = "sha256-e1vhp1YAeyiEuJQ6pviccExOPRcOyuJirn2eyF7705Q=";
   };
 
   # remove the -arch flags which are set by default in the build
