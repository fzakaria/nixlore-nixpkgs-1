From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: 0.2.8 -> 0.3.0
Date: Thu, 25 Jul 2024 17:53:59 +0000
Message-ID: <329959.patch.1f28e85a3f4c@nixpkgs.nixlore.dev>
In-Reply-To: <329959@nixpkgs.nixlore.dev>
References: <329959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329959/commits/1f28e85a3f4cbcbf87af7466c63f63095bf15a1c
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index a1f4dcc20629..122d8fe23e15 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -40,13 +40,13 @@ assert builtins.elem acceleration [
 let
   pname = "ollama";
   # don't forget to invalidate all hashes each update
-  version = "0.2.8";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama";
     rev = "v${version}";
-    hash = "sha256-uir/GoFs0nhhHpznyYkwVjAUWxwjWmGZ7liU2htyQ04=";
+    hash = "sha256-69CpRAggx6a1NJq+CA9QliXuUbDgC1ERRuA3y17KVAM=";
     fetchSubmodules = true;
   };
 
