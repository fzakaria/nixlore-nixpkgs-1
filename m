From: =?utf-8?q?Danilo_B=C3=BCrger?= <danilo.buerger@helsing.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buffrs: 0.9.0 -> 0.10.0
Date: Tue, 15 Apr 2025 15:02:17 +0000
Message-ID: <398889.patch.e7760a2ab26c@nixpkgs.nixlore.dev>
In-Reply-To: <398889@nixpkgs.nixlore.dev>
References: <398889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398889/commits/e7760a2ab26c6e029586caa7cae203e769a8b238
X-GitHub-Login: danilobuerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buffrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buffrs/package.nix b/pkgs/by-name/bu/buffrs/package.nix
index 0b17c5e9d2cd..f72a9c357b16 100644
--- a/pkgs/by-name/bu/buffrs/package.nix
+++ b/pkgs/by-name/bu/buffrs/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "buffrs";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "helsing-ai";
     repo = "buffrs";
     tag = "v${version}";
-    hash = "sha256-c9GjSqVp2wEFgoy8j+Gy5FA3SG4JYEfeSwPWjW81w3Y=";
+    hash = "sha256-lqSaXTuIXeuvS01i/35oLUU39FpVEpMoR3OSRstKhjI=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-E7kskULt2eOY+mZjh6jAftj8ciExUF7d1z1pePTBzvQ=";
+  cargoHash = "sha256-3urjpHMW46ZnPMsiaRgRyhFOKA+080MauNESRjf/W1Y=";
 
   # Disabling tests meant to work over the network, as they will fail
   # inside the builder.
