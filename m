From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.indego: 5.7.2 -> 5.7.4
Date: Mon, 22 Jul 2024 23:49:33 +0000
Message-ID: <329278.patch.721388eccaf7@nixpkgs.nixlore.dev>
In-Reply-To: <329278@nixpkgs.nixlore.dev>
References: <329278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329278/commits/721388eccaf7d475e71b657401ffa67b4554ee0c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sander1988/Indego/releases/tag/5.7.3
https://github.com/sander1988/Indego/releases/tag/5.7.4
---
 .../custom-components/indego/default.nix             | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/indego/default.nix b/pkgs/servers/home-assistant/custom-components/indego/default.nix
index 607590e5bc3d..6f185dd718c5 100644
--- a/pkgs/servers/home-assistant/custom-components/indego/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/indego/default.nix
@@ -6,23 +6,23 @@
 }:
 
 buildHomeAssistantComponent rec {
-  owner = "jm-73";
+  owner = "sander1988";
   domain = "indego";
-  version = "5.7.2";
+  version = "5.7.4";
 
   src = fetchFromGitHub {
-    owner = "jm-73";
+    owner = "sander1988";
     repo = "Indego";
     rev = "refs/tags/${version}";
-    hash = "sha256-9q8aHbAMIA2xKhZl/CDXWSV1ylDCEVkpL8OUlELoG0Q=";
+    hash = "sha256-SiYjducy0NP5bF3STVzhBdnJraNjHywHfD7OmAnYmr0=";
   };
 
   dependencies = [ pyindego ];
 
   meta = with lib; {
     description = "Bosch Indego lawn mower component";
-    changelog = "https://github.com/jm-73/Indego/releases/tag/${version}";
-    homepage = "https://github.com/jm-73/Indego";
+    changelog = "https://github.com/sander1988/Indego/releases/tag/${version}";
+    homepage = "https://github.com/sander1988/Indego";
     license = licenses.asl20;
     maintainers = with maintainers; [ hexa ];
   };
