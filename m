From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vaultwarden.webvault: 2024.5.1 -> 2024.5.1b
Date: Mon, 12 Aug 2024 10:08:12 +0000
Message-ID: <334099.patch.0b2b1a0b3691@nixpkgs.nixlore.dev>
In-Reply-To: <334099@nixpkgs.nixlore.dev>
References: <334099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334099/commits/0b2b1a0b3691738bd57757742f0648bea4d8e701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84b83d4611b85550ec0fba792ccbd458593fbcd5)
---
 pkgs/tools/security/vaultwarden/webvault.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/vaultwarden/webvault.nix b/pkgs/tools/security/vaultwarden/webvault.nix
index bb86f4cb778b..f9b0915d3ff6 100644
--- a/pkgs/tools/security/vaultwarden/webvault.nix
+++ b/pkgs/tools/security/vaultwarden/webvault.nix
@@ -8,13 +8,13 @@
 }:
 
 let
-  version = "2024.5.1";
+  version = "2024.5.1b";
 
   bw_web_builds = fetchFromGitHub {
     owner = "dani-garcia";
     repo = "bw_web_builds";
     rev = "v${version}";
-    hash = "sha256-iNSkvQn3g64pI0uY7M4S7jEiRRDAc0wlPuJevzMJ+dc=";
+    hash = "sha256-5nlFt05ari9ovl+CaoyR/X9BzhsmsGyDt6eGLJ5ae/4=";
   };
 
 in buildNpmPackage rec {
