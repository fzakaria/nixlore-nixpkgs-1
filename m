From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treesheets: unstable-2024-01-21 -> unstable-2024-01-26
Date: Sun, 28 Jan 2024 13:19:29 +0000
Message-ID: <284514.patch.58a5d084ce57@nixpkgs.nixlore.dev>
In-Reply-To: <284514@nixpkgs.nixlore.dev>
References: <284514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284514/commits/58a5d084ce57c7bc001ea0a25a2afff9a0dc3e46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/treesheets/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/treesheets/default.nix b/pkgs/applications/office/treesheets/default.nix
index e7ba57adcc7a..db967e7c0435 100644
--- a/pkgs/applications/office/treesheets/default.nix
+++ b/pkgs/applications/office/treesheets/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "treesheets";
-  version = "unstable-2024-01-21";
+  version = "unstable-2024-01-26";
 
   src = fetchFromGitHub {
     owner = "aardappel";
     repo = "treesheets";
-    rev = "c14f5ef716b9a565ec1d7fbc2e86c73ad144c447";
-    sha256 = "8QcMdkLkYaN7PA9vNYbzM8wwqZR4k7/mcn6USvSNKXk=";
+    rev = "a1705796a8e1eddd63cc847f4c4c71634c5c7eb8";
+    sha256 = "bF24E+30u/8//vAwjXrnUqybieIUlEDYyvI5sHnLkco=";
   };
 
   nativeBuildInputs = [
