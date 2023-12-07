From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sozu: 0.15.15 -> 0.15.17
Date: Thu, 07 Dec 2023 17:06:32 +0000
Message-ID: <272721.patch.7b7f28a26c2c@nixpkgs.nixlore.dev>
In-Reply-To: <272721@nixpkgs.nixlore.dev>
References: <272721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272721/commits/7b7f28a26c2c98c328e3403b9929af7e8f0db5fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sozu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
index 63f94093a84c..1606951120d6 100644
--- a/pkgs/servers/sozu/default.nix
+++ b/pkgs/servers/sozu/default.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sozu";
-  version = "0.15.15";
+  version = "0.15.17";
 
   src = fetchFromGitHub {
     owner = "sozu-proxy";
     repo = pname;
     rev = version;
-    hash = "sha256-zxGP2SWrq8beb+mJpgB39T7B1HpE76YP6se01vMewuw=";
+    hash = "sha256-HfRErtv6uxZWADiudF+F7ij6lNqwb4Pr5NIo9LSjhdw=";
   };
 
-  cargoHash = "sha256-KqCDOWCMRYpBMsESTdhMEgTu6qAxcg4RHe252JBggqs=";
+  cargoHash = "sha256-UlCQa5eD3ZVH/3G4Y0NXYyFj0xGxYphtMEoB8uKKxPk=";
 
   nativeBuildInputs = [ protobuf ];
 
