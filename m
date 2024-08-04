From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-go-grpc: mark as unmaintained
Date: Sun, 04 Aug 2024 07:05:56 +0000
Message-ID: <332177.patch.96d13837d14c@nixpkgs.nixlore.dev>
In-Reply-To: <332177@nixpkgs.nixlore.dev>
References: <332177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332177/commits/96d13837d14c6a9ccc8c681f206cbc7a574fdbb5
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using anything that depends on this anymore myself.

Nobody responded to the pings in https://github.com/NixOS/nixpkgs/pull/319000#pullrequestreview-2109572564
---
 pkgs/development/tools/protoc-gen-go-grpc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/protoc-gen-go-grpc/default.nix b/pkgs/development/tools/protoc-gen-go-grpc/default.nix
index 34d5f22d821f..863b82f3f791 100644
--- a/pkgs/development/tools/protoc-gen-go-grpc/default.nix
+++ b/pkgs/development/tools/protoc-gen-go-grpc/default.nix
@@ -21,6 +21,6 @@ buildGoModule rec {
     description = "Go language implementation of gRPC. HTTP/2 based RPC";
     mainProgram = "protoc-gen-go-grpc";
     license = licenses.asl20;
-    maintainers = [ maintainers.raboof ];
+    maintainers = [ ];
   };
 }
