From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdiskinfo: 0.2 -> 0.3
Date: Mon, 19 Aug 2024 16:29:01 +0000
Message-ID: <335854.patch.418bd720f08d@nixpkgs.nixlore.dev>
In-Reply-To: <335854@nixpkgs.nixlore.dev>
References: <335854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335854/commits/418bd720f08d0450907613e35eda9280489ccc54
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/edisionnano/QDiskInfo/releases/tag/0.3
---
 pkgs/by-name/qd/qdiskinfo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
index 7c66fbd0a78a..41ad61351127 100644
--- a/pkgs/by-name/qd/qdiskinfo/package.nix
+++ b/pkgs/by-name/qd/qdiskinfo/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "QDiskInfo";
-  version = "0.2";
+  version = "0.3";
 
   src = fetchFromGitHub {
     owner = "edisionnano";
     repo = "QDiskInfo";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-YLNpQOmh/exBJDuYRUEvzNv/El4x+PttEoj+aCur9wg=";
+    hash = "sha256-0zF3Nc5K8+K68HOSy30ieYvYP9/oSkTe0+cp0hVo9Gs=";
   };
 
   nativeBuildInputs = [
