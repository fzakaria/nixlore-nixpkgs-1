From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pinecone: cleanup dependencies
Date: Mon, 05 May 2025 17:03:41 +0000
Message-ID: <404417.patch.e82059cd5f09@nixpkgs.nixlore.dev>
In-Reply-To: <404417@nixpkgs.nixlore.dev>
References: <404417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404417/commits/e82059cd5f095bbe2615d8a9b935c644103e55e6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pinecone-client/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/pinecone-client/default.nix b/pkgs/development/python-modules/pinecone-client/default.nix
index c3a77eae2bf3..eff92a25eec1 100644
--- a/pkgs/development/python-modules/pinecone-client/default.nix
+++ b/pkgs/development/python-modules/pinecone-client/default.nix
@@ -10,17 +10,12 @@
   pythonOlder,
   pyyaml,
   requests,
-  pandas,
   setuptools,
   tqdm,
   typing-extensions,
   pinecone-plugin-interface,
   pinecone-plugin-inference,
   urllib3,
-  googleapis-common-protos,
-  lz4,
-  protobuf,
-  grpcio,
 }:
 
 buildPythonPackage rec {
