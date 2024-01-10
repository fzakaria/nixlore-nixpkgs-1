From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] titanium-alloy: 2.0.2 -> 2.1.0
Date: Wed, 10 Jan 2024 20:30:20 +0000
Message-ID: <280110.patch.bc74add92e2c@nixpkgs.nixlore.dev>
In-Reply-To: <280110@nixpkgs.nixlore.dev>
References: <280110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280110/commits/bc74add92e2c188262991fb38c8c4663ba3f59a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/titanium-alloy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/mobile/titanium-alloy/default.nix b/pkgs/development/mobile/titanium-alloy/default.nix
index bb45289e3f40..01ab435b3ac0 100644
--- a/pkgs/development/mobile/titanium-alloy/default.nix
+++ b/pkgs/development/mobile/titanium-alloy/default.nix
@@ -5,16 +5,16 @@
 
 buildNpmPackage rec {
   pname = "alloy";
-  version = "2.0.2";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "tidev";
     repo = "alloy";
     rev = version;
-    hash = "sha256-s1hAbbUy7k/GacBIk8OMD48/1IUcRcpV3LnrCCZim1A=";
+    hash = "sha256-OQfZNmrR+aPS/s+h1Wy2zGqe6djD0PCltFh5KtdfDWg=";
   };
 
-  npmDepsHash = "sha256-YNyFrO6+oFluyk3TlUf/0vdHrgTJ3l5DN801wnpBa6s=";
+  npmDepsHash = "sha256-Rd4UpflYD90QYwBof91WUO6XwNgsLuXITH35G0lspz0=";
 
   dontNpmBuild = true;
 
