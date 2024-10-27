From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.grpcio: fix src hash
Date: Sun, 27 Oct 2024 16:21:44 +0000
Message-ID: <351693.patch.8fbfbf557a7a@nixpkgs.nixlore.dev>
In-Reply-To: <351693@nixpkgs.nixlore.dev>
References: <351693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351693/commits/8fbfbf557a7aae568bf492710c34c9e75def8bf3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version was bumped, but src wasn't updated to reflect that.

Fixes: da16a24 ("python312Packages.grpcio: 1.64.1 -> 1.67.0")
---
 pkgs/development/python-modules/grpcio/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index 976b3e9c2736..01751b4145a2 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -5,7 +5,6 @@
   c-ares,
   cython,
   fetchPypi,
-  grpc,
   openssl,
   pkg-config,
   protobuf,
@@ -23,7 +22,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-VjWIxYe3XDS5KLxChUjlsA6jjEaXIYGk2Ldbp+PyQjE=";
+    hash = "sha256-4JCyVT4Noch1RJyOdQc91EFd1xyb3mpAYkD99MDuRnw=";
   };
 
   outputs = [
