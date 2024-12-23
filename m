From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.junit: 2.0.2 -> 2.2.0
Date: Mon, 23 Dec 2024 02:23:16 +0000
Message-ID: <367529.patch.714824667003@nixpkgs.nixlore.dev>
In-Reply-To: <367529@nixpkgs.nixlore.dev>
References: <367529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367529/commits/714824667003a181b1f226d43c10ee7808ce5106
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/junit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/junit/default.nix b/pkgs/development/ocaml-modules/junit/default.nix
index e615c40d9a58..94959945cec0 100644
--- a/pkgs/development/ocaml-modules/junit/default.nix
+++ b/pkgs/development/ocaml-modules/junit/default.nix
@@ -8,11 +8,11 @@
 
 buildDunePackage (rec {
   pname = "junit";
-  version = "2.0.2";
+  version = "2.2.0";
 
   src = fetchurl {
     url = "https://github.com/Khady/ocaml-junit/releases/download/${version}/junit-${version}.tbz";
-    sha256 = "00bbx5j8vsy9fqbc04xa3lsalaxicirmbczr65bllfk1afv43agx";
+    sha256 = "sha256-0KsbCOe7VtOVUTno/9jPB0jxuVKvAHLJ+ejZFNUx2Qo=";
   };
 
   propagatedBuildInputs = [
