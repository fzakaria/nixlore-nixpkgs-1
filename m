From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Remove buildPackages and test-pkgs from excluded-attrnames-at-any-depth
Date: Thu, 04 Jul 2024 23:07:39 +0000
Message-ID: <324696.patch.bb7a5dd57914@nixpkgs.nixlore.dev>
In-Reply-To: <324696@nixpkgs.nixlore.dev>
References: <324696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324696/commits/bb7a5dd5791401c434d83ceb81cf1eba4c1683f1
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-attrpaths-superset.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index e9b13437742a..7a2b04169f4d 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -75,11 +75,7 @@ let
     newScope = true;
     scope = true;
     pkgs = true;
-    test-pkgs = true;
-
-    buildPackages = true;
     buildFreebsd = true;
-
     callPackage = true;
     mkDerivation = true;
     overrideDerivation = true;
