From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cegui: 0-unstable-2023-03-18 -> 0-unstable-2025-04-06
Date: Tue, 15 Apr 2025 17:21:09 +0000
Message-ID: <398922.patch.2f256b9ec39a@nixpkgs.nixlore.dev>
In-Reply-To: <398922@nixpkgs.nixlore.dev>
References: <398922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398922/commits/2f256b9ec39a79ba9b761be8e53e010826d09de9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cegui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cegui/package.nix b/pkgs/by-name/ce/cegui/package.nix
index cf7c9707744f..b3293c2ef5c2 100644
--- a/pkgs/by-name/ce/cegui/package.nix
+++ b/pkgs/by-name/ce/cegui/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "cegui";
-  version = "0-unstable-2023-03-18";
+  version = "0-unstable-2025-04-06";
 
   src = fetchFromGitHub {
     owner = "paroj";
     repo = "cegui";
-    rev = "186ce900e293b98f2721c11930248a8de54aa338";
-    hash = "sha256-RJ4MnxklcuxC+ZYEbfma5RDc2aeJ95LuTwNk+FnEhdo=";
+    rev = "a630bcc3f1e4b66edcf0fd00edcb9b29ad8446a3";
+    hash = "sha256-9lZ7eBwmxZ33XNDJXQ2lbCcH5JyH0KoY1mj/g+2HOJs=";
   };
 
   strictDeps = true;
