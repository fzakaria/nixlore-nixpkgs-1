From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limo: 1.0.8.2 -> 1.0.9
Date: Sun, 15 Dec 2024 02:11:57 +0000
Message-ID: <365283.patch.b3cc4e48b2ff@nixpkgs.nixlore.dev>
In-Reply-To: <365283@nixpkgs.nixlore.dev>
References: <365283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365283/commits/b3cc4e48b2ffd883e71d2749efa001ddd2b28d17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
index 81fbb5743cba..ffbd79700933 100644
--- a/pkgs/by-name/li/limo/package.nix
+++ b/pkgs/by-name/li/limo/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "limo";
-  version = "1.0.8.2";
+  version = "1.0.9";
 
   src = fetchFromGitHub {
     owner = "limo-app";
     repo = "limo";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-6rv1IjWb/nrymd57CtrlAjX2KfMYlYNnfiodiRAJ1Ok=";
+    hash = "sha256-ytSlR6JhR7qYT/jCbTthHWc+YOX4AbJs9a4GRdgHj5c=";
   };
 
   patches = lib.optionals (!withUnrar) [
