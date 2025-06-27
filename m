From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.netbox-floorplan-plugin: enable python 3.13 support
Date: Fri, 27 Jun 2025 21:55:18 +0000
Message-ID: <420644.patch.cdcc5872f34d@nixpkgs.nixlore.dev>
In-Reply-To: <420644@nixpkgs.nixlore.dev>
References: <420644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420644/commits/cdcc5872f34df18f0955857a3b2db67083407a3e
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netbox-floorplan-plugin/default.nix          | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix b/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
index f54ed5813342..1d219798d5af 100644
--- a/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
+++ b/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.7.0";
   pyproject = true;
 
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-floorplan-plugin";
