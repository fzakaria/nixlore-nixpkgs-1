From: "skal" <pascal.massimino@helsing.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] use libusb1 instead of libusb
Date: Fri, 21 Feb 2025 15:31:00 +0000
Message-ID: <383974.patch.9adf90ec3705@nixpkgs.nixlore.dev>
In-Reply-To: <383974@nixpkgs.nixlore.dev>
References: <383974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383974/commits/9adf90ec3705db6cfc1e22b4a963669c4694adf1
X-GitHub-Login: skal-hs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openeb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openeb/package.nix b/pkgs/by-name/op/openeb/package.nix
index 4bd969321034..be19f44b5d0a 100644
--- a/pkgs/by-name/op/openeb/package.nix
+++ b/pkgs/by-name/op/openeb/package.nix
@@ -7,7 +7,7 @@
   protobuf,
   makeWrapper,
   opencv,
-  libusb,
+  libusb1,
   boost,
   libGL,
   glew,
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     opencv
-    libusb
+    libusb1
     boost
     libGL
     glew
