From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.python-neutronclient: drop iso8601 dependency
Date: Sun, 13 Apr 2025 12:03:48 +0000
Message-ID: <398339.patch.59d5d704c7ed@nixpkgs.nixlore.dev>
In-Reply-To: <398339@nixpkgs.nixlore.dev>
References: <398339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398339/commits/59d5d704c7ed3e206784a9ff4988c49eff8999c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/openstack/python-neutronclient/commit/370bd215c7fb59822e529ae2a0a136803d40e535
---
 .../development/python-modules/python-neutronclient/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
index 9aad7913c8d8..697900ca3dcd 100644
--- a/pkgs/development/python-modules/python-neutronclient/default.nix
+++ b/pkgs/development/python-modules/python-neutronclient/default.nix
@@ -7,7 +7,6 @@
   pbr,
   cliff,
   debtcollector,
-  iso8601,
   netaddr,
   openstacksdk,
   osc-lib,
@@ -51,7 +50,6 @@ buildPythonPackage rec {
   dependencies = [
     cliff
     debtcollector
-    iso8601
     netaddr
     openstacksdk
     osc-lib
