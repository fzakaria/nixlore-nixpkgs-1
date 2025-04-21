From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubports-pdk: 0-unstable-2024-08-28 -> 0-unstable-2025-04-06
Date: Mon, 21 Apr 2025 10:31:43 +0000
Message-ID: <400506.patch.05ba300fbf74@nixpkgs.nixlore.dev>
In-Reply-To: <400506@nixpkgs.nixlore.dev>
References: <400506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400506/commits/05ba300fbf7495bb52b9bff8d4d736236051ddf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubports-pdk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ub/ubports-pdk/package.nix b/pkgs/by-name/ub/ubports-pdk/package.nix
index 8d3f124a6804..06f4c5ccc5aa 100644
--- a/pkgs/by-name/ub/ubports-pdk/package.nix
+++ b/pkgs/by-name/ub/ubports-pdk/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ubports-pdk";
-  version = "0-unstable-2024-08-28";
+  version = "0-unstable-2025-04-06";
 
   src = fetchFromGitHub {
     owner = "ubports";
     repo = "ubports-pdk";
-    rev = "ce16915f1ec2aa54bc0f010db7603fbb0deebf4b";
-    hash = "sha256-jxlia3RgH3DAUO5OK3jB4IH0vUoG2XZKmODq4VhwJFE=";
+    rev = "9140e410a0c9b8ba775a2eaff89992ff3ee27f9f";
+    hash = "sha256-u0v7rUsIEvGmVr7gIbcH0pX+WagWyMEu2tqASwL5lEg=";
   };
 
   strictDeps = true;
