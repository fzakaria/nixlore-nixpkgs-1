From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasmer: 4.2.7 -> 4.2.8
Date: Sat, 06 Apr 2024 02:33:32 +0000
Message-ID: <301987.patch.ca50dbe6e78e@nixpkgs.nixlore.dev>
In-Reply-To: <301987@nixpkgs.nixlore.dev>
References: <301987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301987/commits/ca50dbe6e78ea9804bded577416d7a8c24d62a65
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wasmerio/wasmer/compare/refs/tags/v4.2.7...v4.2.8
---
 pkgs/development/interpreters/wasmer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
index a509107ec163..87207497cd39 100644
--- a/pkgs/development/interpreters/wasmer/default.nix
+++ b/pkgs/development/interpreters/wasmer/default.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wasmer";
-  version = "4.2.7";
+  version = "4.2.8";
 
   src = fetchFromGitHub {
     owner = "wasmerio";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-jyA1DUouODq9giAWeGOw7VMGwA+FbyqpEU77jtCb5v4=";
+    hash = "sha256-HjEKC5Mnha+G2UFwAbFwx28qimSVY6aajTNjrOrPQFk=";
   };
 
-  cargoHash = "sha256-EpHM8YaT2Ty9IBX/gXEa9n8006A9Y5/fq/ueODxHlnc=";
+  cargoHash = "sha256-CgD+0NfQibJS5x/snq9MdmUEx6sBlv07C/c1dcON3rQ=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
