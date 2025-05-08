From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrsync: unstable-2022-05-08 -> unstable-2025-01-27
Date: Thu, 08 May 2025 06:24:00 +0000
Message-ID: <405134.patch.b05c5664a077@nixpkgs.nixlore.dev>
In-Reply-To: <405134@nixpkgs.nixlore.dev>
References: <405134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405134/commits/b05c5664a0771b368386bfab5aeb9ffb01368fb5
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrsync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openrsync/package.nix b/pkgs/by-name/op/openrsync/package.nix
index 639ffeec28ab..bd7df3bcd42b 100644
--- a/pkgs/by-name/op/openrsync/package.nix
+++ b/pkgs/by-name/op/openrsync/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation {
   pname = "openrsync";
-  version = "unstable-2022-05-08";
+  version = "unstable-2025-01-27";
 
   src = fetchFromGitHub {
     owner = "kristapsdz";
     repo = "openrsync";
-    rev = "f50d0f8204ea18306a0c29c6ae850292ea826995";
-    hash = "sha256-4tygoCQGIM0wqLfdWp55/oOPhD3lPUuTd9/LXQAASXU=";
+    rev = "a257c0f495af2b5ee6b41efc6724850a445f87ed";
+    hash = "sha256-pc1lo8d5FY8/1K2qUWzSlrSnA7jnRg4FQRyHqC8I38k=";
   };
 
   # Uses oconfigure
