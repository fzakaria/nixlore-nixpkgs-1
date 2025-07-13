From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wheel: update hash
Date: Sun, 13 Jul 2025 11:42:33 +0000
Message-ID: <424809.patch.fa19c11edada@nixpkgs.nixlore.dev>
In-Reply-To: <424809@nixpkgs.nixlore.dev>
References: <424809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424809/commits/fa19c11edada2412b230d756e609ea18c62ec532
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/b2fc3a5923ff22751764930439e67582786e074c
seems to have forgotten to update the hash so this was still pointing
to the old source code.

Seems to be genuine human error in this case but
it is what https://github.com/NixOS/rfcs/pull/171#issuecomment-2096283938
describes.

Luckily 0.45.1 doesn't have any known vulns
---
 pkgs/development/python-modules/wheel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wheel/default.nix b/pkgs/development/python-modules/wheel/default.nix
index ffed1c4a18e0..1bc96ff57b58 100644
--- a/pkgs/development/python-modules/wheel/default.nix
+++ b/pkgs/development/python-modules/wheel/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "pypa";
     repo = "wheel";
     tag = version;
-    hash = "sha256-tgueGEWByS5owdA5rhXGn3qh1Vtf0HGYC6+BHfrnGAs=";
+    hash = "sha256-iyGfGr3pLVZSEIHetjsPbIIXkuXrmIPiSqqOw31l9Qw=";
   };
 
   nativeBuildInputs = [ flit-core ];
