From: "gaykitty" <126119280+gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stargazer: 1.2.2 -> 1.2.3
Date: Sun, 01 Sep 2024 18:59:00 +0000
Message-ID: <338872.patch.b29c4981f2a7@nixpkgs.nixlore.dev>
In-Reply-To: <338872@nixpkgs.nixlore.dev>
References: <338872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338872/commits/b29c4981f2a768a6845fd689fb23ca6aed5d103e
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gemini/stargazer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/gemini/stargazer/default.nix b/pkgs/servers/gemini/stargazer/default.nix
index 193aa6c23c1c..4b5db803e88f 100644
--- a/pkgs/servers/gemini/stargazer/default.nix
+++ b/pkgs/servers/gemini/stargazer/default.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "stargazer";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromSourcehut {
     owner = "~zethra";
     repo = "stargazer";
     rev = version;
-    hash = "sha256-RHiwH+PSic64W9BTLnburykurO2Tes0lGy5droexh+0=";
+    hash = "sha256-u7usYSopjBeWaZXQLVJrwcdXw16v0w7MD2tjriuZ4Ww=";
   };
 
-  cargoHash = "sha256-fzHuztChGtyVTD3wFk6Ke42R0hFA2+HpWcnEbKSYOHY=";
+  cargoHash = "sha256-ZqUwjWuqs9vB87pqEYm2qdmPBHoCNH1NM9zP5qRV0qE=";
 
   doCheck = false; # Uses external testing framework that requires network
 
