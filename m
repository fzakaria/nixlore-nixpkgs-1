From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitebox-tools: adoption by the geospatial team
Date: Wed, 30 Oct 2024 16:07:43 +0000
Message-ID: <352407.patch.b9dac9e5153b@nixpkgs.nixlore.dev>
In-Reply-To: <352407@nixpkgs.nixlore.dev>
References: <352407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352407/commits/b9dac9e5153b073f30ea282cc70fcf834e3df7a7
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/whitebox-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/gis/whitebox-tools/default.nix b/pkgs/applications/gis/whitebox-tools/default.nix
index 199595a65838..1409410d07ac 100644
--- a/pkgs/applications/gis/whitebox-tools/default.nix
+++ b/pkgs/applications/gis/whitebox-tools/default.nix
@@ -46,6 +46,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://jblindsay.github.io/ghrg/WhiteboxTools/index.html";
     description = "Advanced geospatial data analysis platform";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mpickering ];
+    maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ mpickering ]);
   };
 }
