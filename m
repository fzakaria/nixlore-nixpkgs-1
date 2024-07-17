From: "IbrahimOuhamou" <ouhamouy10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] changed all-packages.nix to call popping-dikr/package.nix directly
Date: Wed, 17 Jul 2024 12:34:02 +0000
Message-ID: <327904.patch.1f942b77fb54@nixpkgs.nixlore.dev>
In-Reply-To: <327904@nixpkgs.nixlore.dev>
References: <327904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327904/commits/1f942b77fb549028bc66c24eeaebf93e75d5a71c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e30c50ab3e7..beb0672791c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30884,7 +30884,7 @@ with pkgs;
   gum = callPackage ../applications/misc/gum { };
   pop = callPackage ../applications/misc/pop { };
 
-  popping-dikr = callPackage ../by-name/po/popping-dikr { };
+  popping-dikr = callPackage ../by-name/po/popping-dikr/package.nix { };
 
   hydrus = python3Packages.callPackage ../applications/graphics/hydrus {
     inherit miniupnpc swftools;
