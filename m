From: "kb" <kim@simple.industries>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ameba: remove kimburgess as maintainer
Date: Fri, 25 Apr 2025 00:57:40 +0000
Message-ID: <401591.patch.a6ec0cd2619b@nixpkgs.nixlore.dev>
In-Reply-To: <401591@nixpkgs.nixlore.dev>
References: <401591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401591/commits/a6ec0cd2619bb89890999e4d742cda1ea5496e0e
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/ameba/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/ameba/package.nix b/pkgs/by-name/am/ameba/package.nix
index 6e0ae32c5f9e..f7f7f8bd98b6 100644
--- a/pkgs/by-name/am/ameba/package.nix
+++ b/pkgs/by-name/am/ameba/package.nix
@@ -25,6 +25,6 @@ crystal.buildCrystalPackage rec {
     homepage = "https://crystal-ameba.github.io";
     changelog = "https://github.com/crystal-ameba/ameba/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ kimburgess ];
+    maintainers = with maintainers; [ ];
   };
 }
