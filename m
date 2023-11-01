From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapcidr: 1.1.13 -> 1.1.14
Date: Wed, 01 Nov 2023 08:31:22 +0000
Message-ID: <264765.patch.803bb08b6c6b@nixpkgs.nixlore.dev>
In-Reply-To: <264765@nixpkgs.nixlore.dev>
References: <264765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264765/commits/803bb08b6c6b6139c0e55a8de29b11a46c2a4368
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/projectdiscovery/mapcidr/compare/refs/tags/v1.1.13...v1.1.14

Changelog: https://github.com/projectdiscovery/mapcidr/releases/tag/v1.1.14
---
 pkgs/tools/misc/mapcidr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/mapcidr/default.nix b/pkgs/tools/misc/mapcidr/default.nix
index 6b8a7efae29d..2cb179fac94d 100644
--- a/pkgs/tools/misc/mapcidr/default.nix
+++ b/pkgs/tools/misc/mapcidr/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "mapcidr";
-  version = "1.1.13";
+  version = "1.1.14";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-ggfk9ceogvTP0Q1RzA6tZgEj+iVVuGa+MU0zSZfO2ZI=";
+    hash = "sha256-Vhh/OS61dfArsowXMogr/bu/gg354nte9PuobD9lCaU=";
   };
 
   vendorHash = "sha256-wqbAOoRQEE7CDmaH5MRzsSKOdyrxwBY/1wDz3MCfsBc=";
