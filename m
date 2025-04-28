From: "Roman Maksimovich" <r.a.maksimovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pshash: 0.1.14.6 -> 0.1.15.0
Date: Mon, 28 Apr 2025 08:58:15 +0000
Message-ID: <402479.patch.714ae7b32bb2@nixpkgs.nixlore.dev>
In-Reply-To: <402479@nixpkgs.nixlore.dev>
References: <402479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402479/commits/714ae7b32bb27561b2126fe8ee39de138e0e7961
X-GitHub-Login: thornoar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pshash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
index fcc3f5b74e99..d5fd1efe885e 100644
--- a/pkgs/by-name/ps/pshash/package.nix
+++ b/pkgs/by-name/ps/pshash/package.nix
@@ -5,12 +5,12 @@
 }:
 haskellPackages.mkDerivation rec {
   pname = "pshash";
-  version = "0.1.14.6";
+  version = "0.1.15.0";
   src = fetchFromGitHub {
     owner = "thornoar";
     repo = "pshash";
     tag = "v${version}";
-    hash = "sha256-gqIdfIC8f9aF4ojHBhKOTvIr34kuTGQ5R/q1D+0c4bA=";
+    hash = "sha256-i3jDt9ghA21OkkKjBk5a7Xok+ESskMPNA8WP+MUZxVk=";
   };
 
   postPatch = ''
