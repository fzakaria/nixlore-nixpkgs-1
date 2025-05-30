From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opshin: 0.24.1 -> 0.24.2
Date: Fri, 30 May 2025 19:39:08 +0000
Message-ID: <402433.c2923323736@nixpkgs.nixlore.dev>
In-Reply-To: <402433@nixpkgs.nixlore.dev>
References: <402433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402433#issuecomment-2923323736
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

forgot:
```patch
diff --git a/pkgs/development/python-modules/uplc/default.nix b/pkgs/development/python-modules/uplc/default.nix
index a2a236a5843f..9642ac5d0acb 100644
--- a/pkgs/development/python-modules/uplc/default.nix
+++ b/pkgs/development/python-modules/uplc/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     setuptools
     poetry-core
     frozendict
-    cbor2WithoutCExtensions
+    cbor2
     frozenlist2
     rply
     pycardano
```
