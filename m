From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: 3.4.0 -> 3.3.2
Date: Sun, 22 Sep 2024 04:46:52 +0000
Message-ID: <343650.patch.5384ef27614a@nixpkgs.nixlore.dev>
In-Reply-To: <343650@nixpkgs.nixlore.dev>
References: <343650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343650/commits/5384ef27614a608fb6cbb541fed9647fcd6a5cd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvswitch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 4502031120c0..2083b538ea9b 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = if withDPDK then "openvswitch-dpdk" else "openvswitch";
-  version = "3.4.0";
+  version = "3.3.2";
 
   kernel = lib.optional (_kernel != null) _kernel.dev;
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     owner = "openvswitch";
     repo = "ovs";
     rev = "refs/tags/v${version}";
-    hash = "sha256-oe6RnSEaK/mFPzTLfsyyd7wijKbv2/tlNUlXZYrb+ko=";
+    hash = "sha256-dSfzuIEwnYNnjqITQ36dgG6Fps6F+bz8qTZpCF8IVm4=";
   };
 
   outputs = [
