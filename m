From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openterface-qt: 0.0.6 -> 0.1.0
Date: Mon, 10 Feb 2025 13:52:00 +0000
Message-ID: <380902.patch.9503c225e237@nixpkgs.nixlore.dev>
In-Reply-To: <380902@nixpkgs.nixlore.dev>
References: <380902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380902/commits/9503c225e237bbab4fd94b716512d40230dee472
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openterface-qt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
index 86c13c0bc70e..d8ca38469218 100644
--- a/pkgs/by-name/op/openterface-qt/package.nix
+++ b/pkgs/by-name/op/openterface-qt/package.nix
@@ -9,12 +9,12 @@
 }:
 stdenv.mkDerivation (final: {
   pname = "openterface-qt";
-  version = "0.0.6";
+  version = "0.1.0";
   src = fetchFromGitHub {
     owner = "TechxArtisanStudio";
     repo = "Openterface_QT";
     rev = "v${final.version}";
-    hash = "sha256-orSOEzyplV0d+faaaRpXeMOhwbnOFxir7DG3LdErCdI=";
+    hash = "sha256-hjiN7iA38lt7JLO+8OcO9YesX12r0SenBxjYCiObfOU=";
   };
   nativeBuildInputs = [
     copyDesktopItems
