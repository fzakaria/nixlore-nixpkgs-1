From: "Edmund Miller" <git@edmundmiller.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextflow: 22.10.6 -> 23.10.1
Date: Tue, 06 Feb 2024 08:41:44 +0000
Message-ID: <286701.patch.1200d6a1c662@nixpkgs.nixlore.dev>
In-Reply-To: <286701@nixpkgs.nixlore.dev>
References: <286701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286701/commits/1200d6a1c66299063da59b68c662fdd7286e9e79
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/nextflow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
index ef0d4c42160a..8c3a3cec4ed3 100644
--- a/pkgs/development/interpreters/nextflow/default.nix
+++ b/pkgs/development/interpreters/nextflow/default.nix
@@ -15,11 +15,11 @@ let
   nextflow =
 stdenv.mkDerivation rec {
   pname = "nextflow";
-  version = "22.10.6";
+  version = "23.10.1";
 
   src = fetchurl {
     url = "https://github.com/nextflow-io/nextflow/releases/download/v${version}/nextflow-${version}-all";
-    hash = "sha256-zeYsKxWRnzr0W6CD+yjoAXwCN/AbN5P4HhH1oftnrjY=";
+    hash = "sha256-XY6xuEkQjgWNu8wNvHN3MSFahaRTUyGTbDZejAbHQJ4=";
   };
 
   nativeBuildInputs = [
