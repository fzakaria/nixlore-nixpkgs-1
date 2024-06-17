From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wiringpi: 2.61-1 -> 3.6
Date: Mon, 17 Jun 2024 18:21:12 +0000
Message-ID: <320589.patch.f841416d21b3@nixpkgs.nixlore.dev>
In-Reply-To: <320589@nixpkgs.nixlore.dev>
References: <320589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320589/commits/f841416d21b3c3102b11eacba496adca88b1acdc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WiringPi/WiringPi/compare/2.61-1...3.6
---
 pkgs/os-specific/linux/wiringpi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/wiringpi/default.nix b/pkgs/os-specific/linux/wiringpi/default.nix
index d65d1450fc9d..a8eb74217a4f 100644
--- a/pkgs/os-specific/linux/wiringpi/default.nix
+++ b/pkgs/os-specific/linux/wiringpi/default.nix
@@ -7,12 +7,12 @@
 }:
 
 let
-  version = "2.61-1";
+  version = "3.6";
   srcAll = fetchFromGitHub {
     owner = "WiringPi";
     repo = "WiringPi";
     rev = version;
-    sha256 = "sha256-VxAaPhaPXd9xYt663Ju6SLblqiSLizauhhuFqCqbO5M=";
+    sha256 = "sha256-Hw81Ua9LTb/9l3Js1rx8TfCOF59MrrvH6AGsAsG1SoE=";
   };
   mkSubProject =
     {
