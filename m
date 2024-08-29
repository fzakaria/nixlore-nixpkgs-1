From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aaaaxy: 1.5.183 -> 1.5.190
Date: Thu, 29 Aug 2024 12:46:57 +0000
Message-ID: <338174.patch.218b5701c1b3@nixpkgs.nixlore.dev>
In-Reply-To: <338174@nixpkgs.nixlore.dev>
References: <338174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338174/commits/218b5701c1b32e986b5a48859c2dcdff0a5c04d9
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/divVerent/aaaaxy/releases/tag/v1.5.190
---
 pkgs/by-name/aa/aaaaxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
index a666b61ff0b0..a3561d811cc8 100644
--- a/pkgs/by-name/aa/aaaaxy/package.nix
+++ b/pkgs/by-name/aa/aaaaxy/package.nix
@@ -20,13 +20,13 @@
 
 buildGoModule rec {
   pname = "aaaaxy";
-  version = "1.5.183";
+  version = "1.5.190";
 
   src = fetchFromGitHub {
     owner = "divVerent";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-uXu9z4J3ufe7thXsAGWGTSgb8LVPboM7CSTNf7NBw1Q=";
+    hash = "sha256-yMap8Po3NeFwaqTn0gCHp8f30iiNg1AmG/ALQcW8eYA=";
     fetchSubmodules = true;
   };
 
