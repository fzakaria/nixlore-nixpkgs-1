From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvmi: 0.14.0-unstable-2024-09-18 -> 0.14.0-unstable-2024-11-07
Date: Wed, 13 Nov 2024 16:53:46 +0000
Message-ID: <355702.patch.be4164cd5574@nixpkgs.nixlore.dev>
In-Reply-To: <355702@nixpkgs.nixlore.dev>
References: <355702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355702/commits/be4164cd5574186fecf7c85a1c0a520f316a78b1
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/li/libvmi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
index a1f314497b7b..ccb85c0b2307 100644
--- a/pkgs/by-name/li/libvmi/package.nix
+++ b/pkgs/by-name/li/libvmi/package.nix
@@ -24,14 +24,14 @@
 
 let
   pname = "libvmi";
-  version = "0.14.0-unstable-2024-09-18";
+  version = "0.14.0-unstable-2024-11-07";
   libVersion = "0.0.15";
 
   src = fetchFromGitHub {
     owner = "libvmi";
     repo = "libvmi";
-    rev = "60ddb31abee62e9bf323c62d4af6ee59b7e2436a";
-    hash = "sha256-IOMfOzp9o2M//GlwOg770aNzPG5IBdc6Omw9O1SEyD4=";
+    rev = "8f9b010b0261dbc11e2dda5e718b0e9507109232";
+    hash = "sha256-CqRv5HgGcCHu1N283NzlkRfFqJlkLUJAz3aMiSXR+0s=";
   };
 in
 
