From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] please-cli: 0.3.0 -> 0.4.2
Date: Tue, 25 Feb 2025 18:01:14 +0000
Message-ID: <385074.patch.e05ba16d00ea@nixpkgs.nixlore.dev>
In-Reply-To: <385074@nixpkgs.nixlore.dev>
References: <385074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385074/commits/e05ba16d00ea4cd41821247baf2089ea75afee3b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6871661baa821e798805e3cf107a88d82e1c9f69)
---
 pkgs/by-name/pl/please-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/please-cli/package.nix b/pkgs/by-name/pl/please-cli/package.nix
index 664b11dcfd2b..24a1ecc940cb 100644
--- a/pkgs/by-name/pl/please-cli/package.nix
+++ b/pkgs/by-name/pl/please-cli/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "please-cli";
-  version = "0.3.0";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "TNG";
     repo = "please-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rJIR4eMhXL4K9iO7JxnkgWNsICV3hPQb0aobWNuHAG0=";
+    hash = "sha256-wgH/43CQ8LCOwoidv9ciOiquHKoWAB6qlpeKN/JdcEc=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
