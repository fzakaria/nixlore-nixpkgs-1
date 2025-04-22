From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.proton-vpn-network-manager: remove broken tag
Date: Tue, 22 Apr 2025 21:50:53 +0000
Message-ID: <400949.patch.30dd3cef6aea@nixpkgs.nixlore.dev>
In-Reply-To: <400949@nixpkgs.nixlore.dev>
References: <400949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400949/commits/30dd3cef6aea023ea98b65ee72a0ce9d70ab524d
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proton-vpn-network-manager/default.nix        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/proton-vpn-network-manager/default.nix b/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
index da9b102da053..937c54b5c103 100644
--- a/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
@@ -77,7 +77,6 @@ buildPythonPackage rec {
   '';
 
   meta = {
-    broken = true; # ModuleNotFoundError: No module named 'proton.vpn.local_agent'
     description = "Provides the necessary functionality for other ProtonVPN components to interact with NetworkManager";
     homepage = "https://github.com/ProtonVPN/python-proton-vpn-network-manager";
     license = lib.licenses.gpl3Only;
