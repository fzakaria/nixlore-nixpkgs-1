From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/45] python312Packages.aioelectricitymaps: update test snapshots
Date: Sun, 08 Dec 2024 16:08:44 +0000
Message-ID: <363268.patch.e892f6e3c70a@nixpkgs.nixlore.dev>
In-Reply-To: <363268@nixpkgs.nixlore.dev>
References: <363268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363268/commits/e892f6e3c70a3c81b6314787ddf5c87076bc631a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioelectricitymaps/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/aioelectricitymaps/default.nix b/pkgs/development/python-modules/aioelectricitymaps/default.nix
index b02c3eed7f0f..4d75deb11315 100644
--- a/pkgs/development/python-modules/aioelectricitymaps/default.nix
+++ b/pkgs/development/python-modules/aioelectricitymaps/default.nix
@@ -51,6 +51,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aioelectricitymaps" ];
 
+  # https://github.com/jpbede/aioelectricitymaps/pull/415
+  pytestFlagsArray = [ "--snapshot-update" ];
+
   meta = with lib; {
     description = "Module for interacting with Electricity maps";
     homepage = "https://github.com/jpbede/aioelectricitymaps";
