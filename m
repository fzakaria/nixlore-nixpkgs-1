From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minixml: 3.3.1 -> 4.0.7
Date: Thu, 19 Dec 2024 10:54:01 +0000
Message-ID: <366496.patch.cb1d43fd24ff@nixpkgs.nixlore.dev>
In-Reply-To: <366496@nixpkgs.nixlore.dev>
References: <366496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366496/commits/cb1d43fd24ffc9549d579efec9bc71fb3524e0da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minixml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minixml/package.nix b/pkgs/by-name/mi/minixml/package.nix
index 0908cd5aa773..e5e162f9d7c7 100644
--- a/pkgs/by-name/mi/minixml/package.nix
+++ b/pkgs/by-name/mi/minixml/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mxml";
-  version = "3.3.1";
+  version = "4.0.7";
 
   src = fetchFromGitHub {
     owner = "michaelrsweet";
     repo = "mxml";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-l7GUA+vlSECi/72eU3Y9COpGtLTRh3vYcHUi+uRkCn8=";
+    sha256 = "sha256-sCPuNguH0IFq63JKyFqzAzMo1ZHE2HPQ+tlKY5/KnJk=";
   };
 
   # remove the -arch flags which are set by default in the build
