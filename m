From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mrmime: 0.6.1 -> 0.7.0
Date: Tue, 11 Mar 2025 03:48:22 +0000
Message-ID: <388878.patch.7510a6d52ac7@nixpkgs.nixlore.dev>
In-Reply-To: <388878@nixpkgs.nixlore.dev>
References: <388878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388878/commits/7510a6d52ac746cda77aaf127bbbbc53847639e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mrmime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mrmime/default.nix b/pkgs/development/ocaml-modules/mrmime/default.nix
index b9a72244300c..c7fa461a364a 100644
--- a/pkgs/development/ocaml-modules/mrmime/default.nix
+++ b/pkgs/development/ocaml-modules/mrmime/default.nix
@@ -26,11 +26,11 @@
 
 buildDunePackage rec {
   pname = "mrmime";
-  version = "0.6.1";
+  version = "0.7.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/mrmime/releases/download/v${version}/mrmime-${version}.tbz";
-    hash = "sha256-Dzsr7xPzu5RIzIdubF4OAAjHJY7CdBVnHRZxQbcCsBY=";
+    hash = "sha256-w23xtro9WgyLLwqdwfqLMN/ZDqwpvFcEvurbsqnsJLc=";
   };
 
   propagatedBuildInputs = [
