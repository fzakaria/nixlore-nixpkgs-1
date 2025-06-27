From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.netbox-topology-views: enable python 3.13 support
Date: Fri, 27 Jun 2025 21:55:19 +0000
Message-ID: <420644.patch.d77d720be102@nixpkgs.nixlore.dev>
In-Reply-To: <420644@nixpkgs.nixlore.dev>
References: <420644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420644/commits/d77d720be102fa644f80f25b3d6d73feb281fe47
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netbox-topology-views/default.nix            | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/netbox-topology-views/default.nix b/pkgs/development/python-modules/netbox-topology-views/default.nix
index 007a94a6225a..0fd6777b38ae 100644
--- a/pkgs/development/python-modules/netbox-topology-views/default.nix
+++ b/pkgs/development/python-modules/netbox-topology-views/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "4.3.0";
   pyproject = true;
 
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-topology-views";
