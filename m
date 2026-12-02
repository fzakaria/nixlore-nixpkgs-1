From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.frigidaire: 0.4.2 -> 0.4.4
Date: Wed, 02 Dec 2026 00:07:32 +0000
Message-ID: <596348.patch.00f401313994@nixpkgs.nixlore.dev>
In-Reply-To: <596348@nixpkgs.nixlore.dev>
References: <596348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596348/commits/00f4013139949d2ab9f0c5ed0195a49aa6e86a07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/frigidaire/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
index 93a1169cac90..56a6c4ae64b0 100644
--- a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "bm1549";
   domain = "frigidaire";
-  version = "0.4.2";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-frigidaire";
     tag = version;
-    hash = "sha256-hPekzDI8C9k44cS/Rb1Xxo903HHPDUWUjR9BdY1kK1o=";
+    hash = "sha256-DfJ1AVa5kXYlNcE3o+2d+IdxTX5wKWRL02eDh3tGE58=";
   };
 
   dependencies = [ frigidaire ];
