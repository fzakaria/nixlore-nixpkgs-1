From: "ilsubyeega" <git@fmt.kr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] application-title-bar: 0.7.5 -> 0.7.7
Date: Tue, 10 Dec 2024 01:45:41 +0000
Message-ID: <363774.patch.886e44f400b2@nixpkgs.nixlore.dev>
In-Reply-To: <363774@nixpkgs.nixlore.dev>
References: <363774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363774/commits/886e44f400b242e324ba1ffddae980fe1471cebf
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/application-title-bar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/application-title-bar/package.nix b/pkgs/by-name/ap/application-title-bar/package.nix
index 468ab23f127f..d9690aa9bdc5 100644
--- a/pkgs/by-name/ap/application-title-bar/package.nix
+++ b/pkgs/by-name/ap/application-title-bar/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "application-title-bar";
-  version = "0.7.5";
+  version = "0.7.7";
 
   src = fetchFromGitHub {
     owner = "antroids";
     repo = "application-title-bar";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-mC7aHZzrahCqLStoc5diiKXpP2LOaK5EwpFVte+qZS4=";
+    hash = "sha256-K4wbEWmeXDxVkVSHCPU8u49A211ZXR1As1k47/ibj/c=";
   };
 
   propagatedUserEnvPkgs = with kdePackages; [ kconfig ];
