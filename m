From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.langfuse: unbreak, add missing dependency
Date: Thu, 06 Feb 2025 12:24:40 +0000
Message-ID: <379820.patch.59f60f3dff7b@nixpkgs.nixlore.dev>
In-Reply-To: <379820@nixpkgs.nixlore.dev>
References: <379820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379820/commits/59f60f3dff7bceef3ec8c2e6dd1e1c4b01f90dc0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langfuse/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/langfuse/default.nix b/pkgs/development/python-modules/langfuse/default.nix
index d1ca1a65af39..f499cb0aca8e 100644
--- a/pkgs/development/python-modules/langfuse/default.nix
+++ b/pkgs/development/python-modules/langfuse/default.nix
@@ -12,6 +12,7 @@
   packaging,
   poetry-core,
   pydantic,
+  requests,
   wrapt,
 }:
 
@@ -38,6 +39,7 @@ buildPythonPackage rec {
     idna
     packaging
     pydantic
+    requests
     wrapt
   ];
 
