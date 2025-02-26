From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inv-sig-helper: 0-unstable-2025-02-15 -> 0-unstable-2025-02-26
Date: Wed, 26 Feb 2025 19:59:55 +0000
Message-ID: <385365.patch.8e8712e595fe@nixpkgs.nixlore.dev>
In-Reply-To: <385365@nixpkgs.nixlore.dev>
References: <385365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385365/commits/8e8712e595fedd943bbb2ac1dac288bea53fa21e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2eb6c7753ce28faf8b9f5760ad0e1a4bb6e7f1e)
---
 pkgs/by-name/in/inv-sig-helper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inv-sig-helper/package.nix b/pkgs/by-name/in/inv-sig-helper/package.nix
index 01814ccbea85..55d78bafc9c9 100644
--- a/pkgs/by-name/in/inv-sig-helper/package.nix
+++ b/pkgs/by-name/in/inv-sig-helper/package.nix
@@ -16,13 +16,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "inv-sig-helper";
-  version = "0-unstable-2025-02-15";
+  version = "0-unstable-2025-02-26";
 
   src = fetchFromGitHub {
     owner = "iv-org";
     repo = "inv_sig_helper";
-    rev = "35bc77247b8718ff2705a5f4cbbb3845d02eb65f";
-    hash = "sha256-WMIKJb85yauEmyfgSl0zNFBfeXya8Ms2MWGNKo6+T1s=";
+    rev = "add99d6a654bae838b030914a7fef8252406fc45";
+    hash = "sha256-p1cbXYmKBoeXF4L9XKc5jc79KW8dxzDbjZiUSMJQDs8=";
   };
 
   useFetchCargoVendor = true;
