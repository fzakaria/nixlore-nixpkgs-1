From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] syspower: 0-unstable-2024-12-10 -> 0-unstable-2024-12-12
Date: Mon, 09 Dec 2024 20:46:15 +0000
Message-ID: <363716.patch.17ffb6015fa1@nixpkgs.nixlore.dev>
In-Reply-To: <363716@nixpkgs.nixlore.dev>
References: <363716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363716/commits/17ffb6015fa1e53d6016d2d99f9f8b480cba9b28
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a crucial bug relating to usage with nixos
---
 pkgs/by-name/sy/syspower/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syspower/package.nix b/pkgs/by-name/sy/syspower/package.nix
index 977ef996c577..d7a01b8b387b 100644
--- a/pkgs/by-name/sy/syspower/package.nix
+++ b/pkgs/by-name/sy/syspower/package.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "System64fumo";
     repo = "syspower";
-    rev = "b205c3443daaee6c3454f23b93b78f42c10221a1";
-    hash = "sha256-kLaWIaMTRurY7a8Nn7C9ft/Zdvx35AiU7Db8n/NFy90=";
+    rev = "323332b4d97a30360455682194ed35868fcbaf71";
+    hash = "sha256-obL9XUf8kONBWZoyrPvN1PWmEyQx8vMsl6KIneSjkGM=";
   };
 
   buildInputs = [
