From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fmt_11: 11.0.1 -> 11.0.2
Date: Mon, 11 Nov 2024 02:17:46 +0000
Message-ID: <355110.patch.5901e2d1780a@nixpkgs.nixlore.dev>
In-Reply-To: <355110@nixpkgs.nixlore.dev>
References: <355110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355110/commits/5901e2d1780a7638ed5244f9b4f7bef52fcbc0f8
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fmtlib/fmt/releases/tag/11.0.2

https://github.com/fmtlib/fmt/compare/11.0.1...11.0.2
---
 pkgs/development/libraries/fmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index f7777bbcdd7c..f651878b5af8 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -85,8 +85,8 @@ in
   };
 
   fmt_11 = generic {
-    version = "11.0.1";
-    sha256 = "sha256-EPidbZxCvysrL64AzbpJDowiNxqy4ii+qwSWAFwf/Ps=";
+    version = "11.0.2";
+    sha256 = "sha256-IKNt4xUoVi750zBti5iJJcCk3zivTt7nU12RIf8pM+0=";
     patches = [
       (fetchpatch {
         name = "get-rid-of-std-copy-fix-clang.patch";
