From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stargazer: 1.3.1 -> 1.1.3
Date: Thu, 05 Sep 2024 20:01:12 +0000
Message-ID: <339887.patch.8d1d1d7e75e9@nixpkgs.nixlore.dev>
In-Reply-To: <339887@nixpkgs.nixlore.dev>
References: <339887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339887/commits/8d1d1d7e75e9f62e07a324b48ecd39006282ddb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gemini/stargazer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/gemini/stargazer/default.nix b/pkgs/servers/gemini/stargazer/default.nix
index 8aae6fa7b7fe..d8fe522d3878 100644
--- a/pkgs/servers/gemini/stargazer/default.nix
+++ b/pkgs/servers/gemini/stargazer/default.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "stargazer";
-  version = "1.3.1";
+  version = "1.1.3";
 
   src = fetchFromSourcehut {
     owner = "~zethra";
     repo = "stargazer";
     rev = version;
-    hash = "sha256-0vbQDHuLrgrsWiOb2hb6lYylJm5o/wOzoDIw85H8Eh0=";
+    hash = "sha256-B+wLkBCwlD10gXY1OCXtJrDCafTW9p9jT0q4wr7O5Yk=";
   };
 
-  cargoHash = "sha256-EtRJsm6jo0fSEN9s0cS4IBWV/NnuUeDTa/x1utbh85k=";
+  cargoHash = "sha256-NS3MnCIGv23bxcGDD0m73ktoKWtPYbnIMqczV8aXqnE=";
 
   passthru = {
     tests.basic-functionality = nixosTests.stargazer;
