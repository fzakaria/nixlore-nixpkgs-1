From: "Shupei Fan" <dymarkfan@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.99.2 -> 1.101.0
Date: Tue, 21 Jan 2025 14:29:26 +0000
Message-ID: <375549.patch.5df3483b2f56@nixpkgs.nixlore.dev>
In-Reply-To: <375549@nixpkgs.nixlore.dev>
References: <375549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375549/commits/5df3483b2f56ba019490dc6f852d7bb2293973cc
X-GitHub-Login: FanShupei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index fd87023d2bbd..721ddd3c0ad8 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -19,12 +19,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "circt";
-  version = "1.99.2";
+  version = "1.101.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     rev = "firtool-${version}";
-    hash = "sha256-zX+mzbfucrXdFN4+j+nAptn3HVLPKVUd55cQRHrpIJg=";
+    hash = "sha256-4pGdb7CZTYjaGgrwRwI9mtmqJaFY7AwGk36PLASUDFU=";
     fetchSubmodules = true;
   };
 
