From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua51Packages.luarocks-nix: 0-unstable-2024-04-29 -> 0-unstable-2024-05-31
Date: Thu, 06 Feb 2025 18:34:38 +0000
Message-ID: <379884.patch.4b1a17c22709@nixpkgs.nixlore.dev>
In-Reply-To: <379884@nixpkgs.nixlore.dev>
References: <379884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379884/commits/4b1a17c22709d4fd289654b77f7746a183878d6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/luarocks/luarocks-nix.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
index caafc15fbe8a..698c5c75bdfe 100644
--- a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
+++ b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
@@ -8,13 +8,13 @@
 
 luarocks_bootstrap.overrideAttrs (old: {
   pname = "luarocks-nix";
-  version = "0-unstable-2024-04-29";
+  version = "0-unstable-2024-05-31";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "luarocks-nix";
-    rev = "a473a8f479711682f5b97a72362736d96efd463b";
-    hash = "sha256-hsjv+jlLsoIDM4gB/0mFeoVu1YZ1I9ELDALLTEnlCF0=";
+    rev = "9d0440da358eac11afdbef392e2cf3272a8c7101";
+    hash = "sha256-9SC+YQ06u35LN3mPohG7Lz0eLXPsMGKG3mhS+0zSO7Y=";
   };
 
   propagatedNativeBuildInputs = old.propagatedNativeBuildInputs ++ [
