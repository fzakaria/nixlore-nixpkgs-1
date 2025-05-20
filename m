From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.condense-json: 0.1.2 -> 0.1.3
Date: Tue, 20 May 2025 21:36:16 +0000
Message-ID: <409205.patch.646caed84fc4@nixpkgs.nixlore.dev>
In-Reply-To: <409205@nixpkgs.nixlore.dev>
References: <409205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409205/commits/646caed84fc41f912334f057d16621b9eaefa757
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/condense-json/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/condense-json/default.nix b/pkgs/development/python-modules/condense-json/default.nix
index 422aa5dacf2d..3c81a79b3cf5 100644
--- a/pkgs/development/python-modules/condense-json/default.nix
+++ b/pkgs/development/python-modules/condense-json/default.nix
@@ -7,14 +7,14 @@
 }:
 buildPythonPackage rec {
   pname = "condense-json";
-  version = "0.1.2";
+  version = "0.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "condense-json";
     tag = version;
-    hash = "sha256-eZ8d8N7k8VL7dFkORHmp7JmHM1/11Km8BCriWw/LiwE=";
+    hash = "sha256-vMh6GLWqae0Ave3FmrGQuVCgFzYMGCIe76mGNDMrBdU=";
   };
 
   build-system = [
