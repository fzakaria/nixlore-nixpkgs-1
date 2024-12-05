From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] libetonyek: unpin Boost
Date: Thu, 05 Dec 2024 15:39:42 +0000
Message-ID: <362112.patch.818fdedec93c@nixpkgs.nixlore.dev>
In-Reply-To: <362112@nixpkgs.nixlore.dev>
References: <362112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362112/commits/818fdedec93c341ab41f3be6fb074abcec98cf61
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libetonyek/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libetonyek/package.nix b/pkgs/by-name/li/libetonyek/package.nix
index 393f542a9ea9..ec7b9b4a82d1 100644
--- a/pkgs/by-name/li/libetonyek/package.nix
+++ b/pkgs/by-name/li/libetonyek/package.nix
@@ -3,8 +3,7 @@
 , fetchFromGitHub
 , autoreconfHook
 , pkg-config
-# fails on older Boost due to https://github.com/boostorg/phoenix/issues/111
-, boost184
+, boost
 , cppunit
 , glm
 , gperf
@@ -32,7 +31,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    boost184
+    boost
     cppunit
     glm
     gperf
