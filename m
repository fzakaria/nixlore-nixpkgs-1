From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gh-cal-bis: init
Date: Wed, 11 Dec 2024 15:16:03 +0000
Message-ID: <364254.patch.aea0424b31df@nixpkgs.nixlore.dev>
In-Reply-To: <364254@nixpkgs.nixlore.dev>
References: <364254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364254/commits/aea0424b31df8e83dde85c686c72e9282ac1ebab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb11c228e44b..24810f5f7325 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1012,6 +1012,7 @@ with pkgs;
   });
 
   gh-cal = callPackage ../tools/misc/gh-cal { };
+  gh-cal-bis = callPackage ../tools/misc/gh-cal { };
 
   gp-saml-gui = python3Packages.callPackage ../tools/networking/gp-saml-gui { };
 
