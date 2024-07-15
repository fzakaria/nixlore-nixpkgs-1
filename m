From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envision-unwrapped: 0-unstable-2024-06-25 -> 0-unstable-2024-07-03
Date: Mon, 15 Jul 2024 05:50:12 +0000
Message-ID: <327266.patch.ef6a5b71eae8@nixpkgs.nixlore.dev>
In-Reply-To: <327266@nixpkgs.nixlore.dev>
References: <327266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327266/commits/ef6a5b71eae8726f0b0429baa2fed7d97f8b2749
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
index 1f57987aa3bc..136491c5c142 100644
--- a/pkgs/by-name/en/envision-unwrapped/package.nix
+++ b/pkgs/by-name/en/envision-unwrapped/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "envision-unwrapped";
-  version = "0-unstable-2024-06-25";
+  version = "0-unstable-2024-07-03";
 
   src = fetchFromGitLab {
     owner = "gabmus";
     repo = "envision";
-    rev = "b594f75778961c281daca398011914e9ac14b753";
-    hash = "sha256-felt9KdgVrXSgoufw/+gDlluqdv8vySDqwskQ0t2JOM=";
+    rev = "6cf5e40b96d1cbd99a3cfcef1f03899356e79448";
+    hash = "sha256-a/IUNGoq9OKEC3uCg6PUp2TRHkfm4mTT3QQ8SfA29RU=";
   };
 
   strictDeps = true;
