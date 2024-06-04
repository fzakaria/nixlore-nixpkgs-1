From: "Giang (Zach) Nguyen" <giang.nghg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] docs: add comment explaining custom built urllib3
Date: Tue, 04 Jun 2024 07:19:21 +0000
Message-ID: <317131.patch.9d213db575ab@nixpkgs.nixlore.dev>
In-Reply-To: <317131@nixpkgs.nixlore.dev>
References: <317131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317131/commits/9d213db575ab5a42229697f86e2956082681d92f
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dxpy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dxpy/default.nix b/pkgs/development/python-modules/dxpy/default.nix
index 90c227497299..cc18cca0f8d8 100644
--- a/pkgs/development/python-modules/dxpy/default.nix
+++ b/pkgs/development/python-modules/dxpy/default.nix
@@ -17,6 +17,7 @@
 }:
 
 let
+  # Currently, dxpy only works with urllib3-2.1.0
   urllib3_210 = urllib3.overrideAttrs (
     { pname, ... }:
     rec {
