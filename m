From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wasmer: 4.2.8 -> 4.3.0
Date: Sat, 06 Apr 2024 02:33:33 +0000
Message-ID: <301987.patch.6efa765dac51@nixpkgs.nixlore.dev>
In-Reply-To: <301987@nixpkgs.nixlore.dev>
References: <301987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301987/commits/6efa765dac513b933a976abc492d412b86f20484
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wasmerio/wasmer/compare/refs/tags/v4.2.8...v4.3.0
---
 pkgs/development/interpreters/wasmer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
index 87207497cd39..8bf86d92e660 100644
--- a/pkgs/development/interpreters/wasmer/default.nix
+++ b/pkgs/development/interpreters/wasmer/default.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wasmer";
-  version = "4.2.8";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "wasmerio";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-HjEKC5Mnha+G2UFwAbFwx28qimSVY6aajTNjrOrPQFk=";
+    hash = "sha256-PMWubaMFhJSdjJk+WHt2gsiGykeL+vkw2nNZmQp1jv0=";
   };
 
-  cargoHash = "sha256-CgD+0NfQibJS5x/snq9MdmUEx6sBlv07C/c1dcON3rQ=";
+  cargoHash = "sha256-1Y+QFMfvxZRDvU6mfCZnsMFjArstzMtUuZ8OdVW+MMs=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
