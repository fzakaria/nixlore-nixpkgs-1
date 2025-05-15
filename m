From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [kicad]: also wrap kicad-cli
Date: Thu, 15 May 2025 23:43:43 +0000
Message-ID: <407477.patch.73e01a9113ed@nixpkgs.nixlore.dev>
In-Reply-To: <407477@nixpkgs.nixlore.dev>
References: <407477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407477/commits/73e01a9113ed3733e8343b90d22a3961486a1aec
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 50afc63be481..89e3d6350203 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -266,13 +266,13 @@ stdenv.mkDerivation rec {
         "pcb_calculator"
         "pl_editor"
         "bitmap2component"
+        "kicad-cli"
       ];
       utils = [
         "dxf2idf"
         "idf2vrml"
         "idfcyl"
         "idfrect"
-        "kicad-cli"
       ];
     in
     (concatStringsSep "\n" (flatten [
