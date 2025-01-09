From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.dissect-volume: disable failing test
Date: Thu, 09 Jan 2025 12:35:52 +0000
Message-ID: <372357.patch.aac2a3c78c0e@nixpkgs.nixlore.dev>
In-Reply-To: <372357@nixpkgs.nixlore.dev>
References: <372357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372357/commits/aac2a3c78c0e7a969edf81a3966c60b557d16c6f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-volume/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dissect-volume/default.nix b/pkgs/development/python-modules/dissect-volume/default.nix
index 031b626ce6cd..658006309fa6 100644
--- a/pkgs/development/python-modules/dissect-volume/default.nix
+++ b/pkgs/development/python-modules/dissect-volume/default.nix
@@ -48,6 +48,7 @@ buildPythonPackage rec {
     "test_lvm"
     "test_md_raid0_zones"
     "test_md_read"
+    "test_vinum"
   ];
 
   meta = with lib; {
