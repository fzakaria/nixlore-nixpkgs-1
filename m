From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python313Packages.proton-vpn-network-manager: mark broken
Date: Tue, 22 Apr 2025 01:03:19 +0000
Message-ID: <400707.patch.84faa614a525@nixpkgs.nixlore.dev>
In-Reply-To: <400707@nixpkgs.nixlore.dev>
References: <400707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400707/commits/84faa614a5256a84e3dd4e445053ff76f4c0a5d4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proton-vpn-network-manager/default.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/proton-vpn-network-manager/default.nix b/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
index 937c54b5c103..da9b102da053 100644
--- a/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-network-manager/default.nix
@@ -77,6 +77,7 @@ buildPythonPackage rec {
   '';
 
   meta = {
+    broken = true; # ModuleNotFoundError: No module named 'proton.vpn.local_agent'
     description = "Provides the necessary functionality for other ProtonVPN components to interact with NetworkManager";
     homepage = "https://github.com/ProtonVPN/python-proton-vpn-network-manager";
     license = lib.licenses.gpl3Only;
