From: "William G Underwood" <42812654+WGUNDERWOOD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tex-fmt: 0.5.7 -> 0.5.8
Date: Fri, 11 Dec 2026 18:12:26 +0000
Message-ID: <600941.patch.a7a6243e3e71@nixpkgs.nixlore.dev>
In-Reply-To: <600941@nixpkgs.nixlore.dev>
References: <600941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600941/commits/a7a6243e3e7157dd4435bbbdcb8e82c868438e38
X-GitHub-Login: WGUNDERWOOD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tex-fmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tex-fmt/package.nix b/pkgs/by-name/te/tex-fmt/package.nix
index 75576020dd78..554a3ee0acc6 100644
--- a/pkgs/by-name/te/tex-fmt/package.nix
+++ b/pkgs/by-name/te/tex-fmt/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tex-fmt";
-  version = "0.5.7";
+  version = "0.5.8";
 
   src = fetchFromGitHub {
     owner = "WGUNDERWOOD";
     repo = "tex-fmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7CEYY2wHibE5BK4qzFe3NZKiuKD5aikeBk3+NSJs+G4=";
+    hash = "sha256-bXLElbxiu3+o3045LAByrEAAvJAI2mzXtC40M+IC2po=";
   };
 
-  cargoHash = "sha256-gHpLSgRLvPJtoPrCtWS1+6bKT0i+86yvjQ5mm59yXsc=";
+  cargoHash = "sha256-72uA+zA3FX/6MpqjWH88DZJZiqdOv7nzTSDzQEklygM=";
 
   nativeBuildInputs = [ installShellFiles ];
 
