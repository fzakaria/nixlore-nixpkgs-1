From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emiluaPlugins.botan: 1.1.1 -> 1.2.1
Date: Thu, 13 Mar 2025 00:31:26 +0000
Message-ID: <389399.patch.0f8ac7b5d73b@nixpkgs.nixlore.dev>
In-Reply-To: <389399@nixpkgs.nixlore.dev>
References: <389399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389399/commits/0f8ac7b5d73b52c874e8012106bad9e26874df51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/emilua-plugins/botan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/emilua-plugins/botan/default.nix b/pkgs/development/emilua-plugins/botan/default.nix
index 9f9ec4cce648..806ed5d8526d 100644
--- a/pkgs/development/emilua-plugins/botan/default.nix
+++ b/pkgs/development/emilua-plugins/botan/default.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "emilua-botan";
-  version = "1.1.1";
+  version = "1.2.1";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "botan";
     rev = "v${version}";
-    hash = "sha256-oqJEsVe/mF/v6pCrDDG/Tug4st+LsSlYs4oRvfri8Tc=";
+    hash = "sha256-b5yOkjXKnJBQWSKCqiHJcznH1QOmTVgBbS5IwP3VTXA=";
   };
 
   buildInputs = [
