From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meshtastic: add missing dep, unbreak
Date: Sun, 20 Oct 2024 11:15:54 +0000
Message-ID: <350001.patch.92bdfe37436c@nixpkgs.nixlore.dev>
In-Reply-To: <350001@nixpkgs.nixlore.dev>
References: <350001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350001/commits/92bdfe37436cfd8f089f89f66ad35698b0cf3ff2
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25896de3cbcebc98a3a32d47bf2e1480b538a24a)
---
 pkgs/development/python-modules/meshtastic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/meshtastic/default.nix b/pkgs/development/python-modules/meshtastic/default.nix
index 7fab04572aa6..8fc2d7919b7c 100644
--- a/pkgs/development/python-modules/meshtastic/default.nix
+++ b/pkgs/development/python-modules/meshtastic/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   dotmap,
   fetchFromGitHub,
+  packaging,
   pexpect,
   protobuf,
   pygatt,
@@ -39,6 +40,7 @@ buildPythonPackage rec {
   dependencies = [
     bleak
     dotmap
+    packaging
     pexpect
     protobuf
     pygatt
