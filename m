From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.onlykey-solo-python: fix compatibility with fido2 1.1.3
Date: Wed, 04 Dec 2024 19:16:54 +0000
Message-ID: <361847.patch.8d6a9668f24e@nixpkgs.nixlore.dev>
In-Reply-To: <361847@nixpkgs.nixlore.dev>
References: <361847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361847/commits/8d6a9668f24ed201b77b5741823e12602fb5720a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c99a7de644babeffaded90d6931ea43f8192974)
---
 .../python-modules/onlykey-solo-python/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/onlykey-solo-python/default.nix b/pkgs/development/python-modules/onlykey-solo-python/default.nix
index 53831b63c40c..bff5a0dca626 100644
--- a/pkgs/development/python-modules/onlykey-solo-python/default.nix
+++ b/pkgs/development/python-modules/onlykey-solo-python/default.nix
@@ -28,10 +28,10 @@ buildPythonPackage rec {
   '';
 
   patches = [
-    # https://github.com/trustcrypto/onlykey-solo-python/pull/2
+    # https://github.com/trustcrypto/onlykey-solo-python/pull/3
     (fetchpatch {
-      url = "https://github.com/trustcrypto/onlykey-solo-python/commit/c5a86506f940d4e8fbb670ed665ddca48779cbe9.patch";
-      hash = "sha256-LhCUR5QH9Je/Nr185HgQxfkCtat8W2Huv62zr5Mlrn4=";
+      url = "https://github.com/trustcrypto/onlykey-solo-python/commit/dfebd6b36087f5f918da8c1af5a3236581cccf2d.patch";
+      hash = "sha256-O0XQoWwhwvLc0CchUTXSuWgHMNG2ZPDy7FsU3RQrdp8=";
     })
   ];
 
