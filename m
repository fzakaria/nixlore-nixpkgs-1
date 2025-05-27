From: "Daniel Sampliner" <samplinerD@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] skawarePackages.s6-man-pages: 2.13.0.0.1 -> 2.13.1.0.1
Date: Tue, 27 May 2025 22:47:23 +0000
Message-ID: <411560.patch.07dbed996c2e@nixpkgs.nixlore.dev>
In-Reply-To: <411560@nixpkgs.nixlore.dev>
References: <411560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411560/commits/07dbed996c2e0ba3e8361a3e70fe5c7c4e9f2b97
X-GitHub-Login: daniel-sampliner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/s6/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/s6/default.nix b/pkgs/development/skaware-packages/s6/default.nix
index 0aad3ee9efec..6c69c09c1537 100644
--- a/pkgs/development/skaware-packages/s6/default.nix
+++ b/pkgs/development/skaware-packages/s6/default.nix
@@ -12,8 +12,8 @@ skawarePackages.buildPackage {
 
   manpages = skawarePackages.buildManPages {
     pname = "s6-man-pages";
-    version = "2.13.0.0.1";
-    sha256 = "oZgyJ2mPxpgsV2Le29XM+NsjMhqvDQ70SUZ2gjYg5U8=";
+    version = "2.13.1.0.1";
+    sha256 = "sha256-SChxod/W/KxxSic4ttXigwgRWMWLl9Z66i2t7H1nn/s=";
     description = "Port of the documentation for the s6 supervision suite to mdoc";
     maintainers = [ lib.maintainers.sternenseemann ];
   };
