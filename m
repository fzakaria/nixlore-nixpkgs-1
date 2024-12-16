From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protoc-gen-go-grpc: adopt
Date: Mon, 16 Dec 2024 04:02:03 +0000
Message-ID: <365488.patch.a5c7788bc39d@nixpkgs.nixlore.dev>
In-Reply-To: <365488@nixpkgs.nixlore.dev>
References: <365488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365488/commits/a5c7788bc39d51a6360b59bc133248c318a3feb5
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-go-grpc/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix b/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix
index 271a77e832f5..3bbd1c06a081 100644
--- a/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-go-grpc/package.nix
@@ -18,10 +18,11 @@ buildGoModule rec {
 
   vendorHash = "sha256-y+/hjYUTFZuq55YAZ5M4T1cwIR+XFQBmWVE+Cg1Y7PI=";
 
-  meta = with lib; {
+  meta = {
     description = "Go language implementation of gRPC. HTTP/2 based RPC";
+    homepage = "https://grpc.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aaronjheng ];
     mainProgram = "protoc-gen-go-grpc";
-    license = licenses.asl20;
-    maintainers = [ ];
   };
 }
