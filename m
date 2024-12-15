From: "D. Scott Boggs" <scott@tams.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mullvad: 2024.6 -> 2024.8
Date: Sun, 15 Dec 2024 13:00:50 +0000
Message-ID: <365361.patch.300016acc686@nixpkgs.nixlore.dev>
In-Reply-To: <365361@nixpkgs.nixlore.dev>
References: <365361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365361/commits/300016acc686c4902e0a2dc61f2ee55dc3ef3e21
X-GitHub-Login: dscottboggs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mullvad/mullvad.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
index 22a479156fd1..da93506d702f 100644
--- a/pkgs/applications/networking/mullvad/mullvad.nix
+++ b/pkgs/applications/networking/mullvad/mullvad.nix
@@ -28,14 +28,14 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "mullvad";
-  version = "2024.7";
+  version = "2024.8";
 
   src = fetchFromGitHub {
     owner = "mullvad";
     repo = "mullvadvpn-app";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-me0e8Cb1dRrnAeiCmsXiclcDMruVLV3t0eGAM3RU1es=";
+    hash = "sha256-mDQRIlu1wslgLhYlH87i9yntfPwTd7UQK2c6IoHuIqU=";
   };
 
   useFetchCargoVendor = true;
