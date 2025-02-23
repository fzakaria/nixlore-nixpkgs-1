From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: add numba to dependencies
Date: Sun, 23 Feb 2025 22:38:58 +0000
Message-ID: <384620.patch.f142bfb8c979@nixpkgs.nixlore.dev>
In-Reply-To: <384620@nixpkgs.nixlore.dev>
References: <384620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384620/commits/f142bfb8c979776b326c8fcef342eb868c29c75d
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index c35e30e84f9f..a1d6f26706b0 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -29,6 +29,7 @@
   transformers,
   xformers,
   xgrammar,
+  numba,
   fastapi,
   uvicorn,
   pydantic,
@@ -323,6 +324,7 @@ buildPythonPackage rec {
       uvicorn
       xformers
       xgrammar
+      numba
     ]
     ++ uvicorn.optional-dependencies.standard
     ++ aioprometheus.optional-dependencies.starlette
