From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arm-trusted-firmware: 2.12.1 -> 2.12.4
Date: Tue, 08 Jul 2025 14:05:51 +0000
Message-ID: <423492.patch.6384d4a2c092@nixpkgs.nixlore.dev>
In-Reply-To: <423492@nixpkgs.nixlore.dev>
References: <423492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423492/commits/6384d4a2c0928627b12cb82e8d01e7f7ed128ec0
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/arm-trusted-firmware/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index cde513fafca2..3cdbab54d740 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -40,13 +40,13 @@ let
       {
 
         pname = "arm-trusted-firmware${lib.optionalString (platform != null) "-${platform}"}";
-        version = "2.12.1";
+        version = "2.12.4";
 
         src = fetchFromGitHub {
           owner = "ARM-software";
           repo = "arm-trusted-firmware";
           tag = "lts-v${finalAttrs.version}";
-          hash = "sha256-yPWygW1swSwL3DrHPNIlTeTeV7XG4C9ALFA/+OTiz+4=";
+          hash = "sha256-MUYwydA9/6IcGtgfTujJc28Sz8n513R2vlsfy5erQnw=";
         };
 
         patches = lib.optionals deleteHDCPBlobBeforeBuild [
