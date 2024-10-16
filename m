From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proxmoxer: add pynacl to check inputs to fix tests
Date: Wed, 16 Oct 2024 02:43:02 +0000
Message-ID: <348945.patch.4bf42ee2191a@nixpkgs.nixlore.dev>
In-Reply-To: <348945@nixpkgs.nixlore.dev>
References: <348945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348945/commits/4bf42ee2191addc9c0d2870ee6948357fc0b02aa
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proxmoxer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/proxmoxer/default.nix b/pkgs/development/python-modules/proxmoxer/default.nix
index 8f3ff8621fc8..04f3466209cd 100644
--- a/pkgs/development/python-modules/proxmoxer/default.nix
+++ b/pkgs/development/python-modules/proxmoxer/default.nix
@@ -8,6 +8,7 @@
   requests,
   requests-toolbelt,
   responses,
+  pynacl,
   setuptools,
 }:
 
@@ -36,6 +37,7 @@ buildPythonPackage rec {
     pytestCheckHook
     requests-toolbelt
     responses
+    pynacl
   ];
 
   disabledTestPaths = [
