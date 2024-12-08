From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblxi: 1.21 -> 1.22
Date: Sun, 08 Dec 2024 15:59:30 +0000
Message-ID: <363263.patch.72f2aa5b4275@nixpkgs.nixlore.dev>
In-Reply-To: <363263@nixpkgs.nixlore.dev>
References: <363263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363263/commits/72f2aa5b4275ca8ec17b2526e53e31af59efe2db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblxi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblxi/package.nix b/pkgs/by-name/li/liblxi/package.nix
index e2a6d4f1fa56..ced443d9aa50 100644
--- a/pkgs/by-name/li/liblxi/package.nix
+++ b/pkgs/by-name/li/liblxi/package.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblxi";
-  version = "1.21";
+  version = "1.22";
 
   src = fetchFromGitHub {
     owner = "lxi-tools";
     repo = "liblxi";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZRUYwMy+vvNClHxctoTMDlbnCSp2A0L9roo5KXWCMpI=";
+    hash = "sha256-mbrl/1IxJhnUhvgEpXBtPg5WXfWap6RbfSSOK1ZZcng=";
   };
 
   postPatch = ''
