From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] svt-av1-psy: 2.3.0 -> 2.3.0-B-unstable-2025-02-02
Date: Thu, 13 Mar 2025 18:32:32 +0000
Message-ID: <389589.patch.ce89e4ea8f11@nixpkgs.nixlore.dev>
In-Reply-To: <389589@nixpkgs.nixlore.dev>
References: <389589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389589/commits/ce89e4ea8f1177f19c2ab05c53eae3884a04b8a7
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-psy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1-psy/package.nix b/pkgs/by-name/sv/svt-av1-psy/package.nix
index c9238ed3d7eb..23236f674865 100644
--- a/pkgs/by-name/sv/svt-av1-psy/package.nix
+++ b/pkgs/by-name/sv/svt-av1-psy/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svt-av1-psy";
-  version = "2.3.0";
+  version = "2.3.0-B-unstable-2025-02-02";
 
   src = fetchFromGitHub {
     owner = "psy-ex";
     repo = "svt-av1-psy";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-qySrYZDwmoKf7oAQJlBSWInXeOceGSeL2Kc09SJ5Zs0=";
+    rev = "ec65071b65ee70078229182ce6e1d0f6a4aa1a47";
+    hash = "sha256-98u7J9tqrnc+MbryjWO2r9iuAy6QjJbbq0/o4xRLzhI=";
   };
 
   cmakeBuildType = "Release";
