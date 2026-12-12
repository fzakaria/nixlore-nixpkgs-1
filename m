From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open62541: 1.5.10 -> 1.5.11
Date: Sat, 12 Dec 2026 15:33:29 +0000
Message-ID: <601403.patch.bc3adf1a486b@nixpkgs.nixlore.dev>
In-Reply-To: <601403@nixpkgs.nixlore.dev>
References: <601403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601403/commits/bc3adf1a486bd3834e3efd472153b28c6103ac3a
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/open62541/open62541/releases/tag/v1.5.11
---
 pkgs/by-name/op/open62541/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open62541/package.nix b/pkgs/by-name/op/open62541/package.nix
index d9e44b22447b..562bd969ded4 100644
--- a/pkgs/by-name/op/open62541/package.nix
+++ b/pkgs/by-name/op/open62541/package.nix
@@ -34,13 +34,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open62541";
-  version = "1.5.10";
+  version = "1.5.11";
 
   src = fetchFromGitHub {
     owner = "open62541";
     repo = "open62541";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R6v8tCtrqrrUcqs9/ZN0uV85IUA13csIoxUazvJ1+xo=";
+    hash = "sha256-cCCWQFBtYfqdPtGdAwme53xOnItdCoGVs4ZCHWRESbQ=";
     fetchSubmodules = true;
   };
 
