From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.fileutils: bump minimal ocaml version
Date: Fri, 27 Dec 2024 14:12:14 +0000
Message-ID: <368554.patch.fed037254544@nixpkgs.nixlore.dev>
In-Reply-To: <368554@nixpkgs.nixlore.dev>
References: <368554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368554/commits/fed037254544a4006a4bb9a07461e2d5e37828cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/fileutils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/fileutils/default.nix b/pkgs/development/ocaml-modules/fileutils/default.nix
index f186f15d6b2d..3cca0f46bd6c 100644
--- a/pkgs/development/ocaml-modules/fileutils/default.nix
+++ b/pkgs/development/ocaml-modules/fileutils/default.nix
@@ -17,7 +17,7 @@ buildDunePackage rec {
     hash = "sha256-eW1XkeK/ezv/IAz1BXp6GHhDnrzXTtDxCIz4Z1bVK+Y=";
   };
 
-  minimalOCamlVersion = "4.03";
+  minimalOCamlVersion = "4.14";
 
   propagatedBuildInputs = [
     seq
