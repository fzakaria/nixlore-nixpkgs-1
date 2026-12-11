From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] julia_113: 1.13.4 -> 1.13.5
Date: Fri, 11 Dec 2026 12:21:08 +0000
Message-ID: <600766.patch.bb8953c231ab@nixpkgs.nixlore.dev>
In-Reply-To: <600766@nixpkgs.nixlore.dev>
References: <600766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600766/commits/bb8953c231abc8a02a70732b2029479388128224
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index a4bdc981171a..9885f22c8e81 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -157,8 +157,8 @@ in
   julia_113 = wrapJulia (
     callPackage
       (import ./generic.nix {
-        version = "1.13.4";
-        hash = "sha256-VbtEQsiHo+mfKHtTxGf91eeON2NE6iqEhldC0Ton1xw=";
+        version = "1.13.5";
+        hash = "sha256-uztXSxZBwoiWAIY+4BgsMdKIjuwnkBRxclCQ8Isf2Y4=";
         patches = [
           # Upstream only sets CMAKE_BUILD_RPATH on Darwin (JuliaLang/julia#63103).
           # On Linux in the Nix sandbox, intermediate build tools like llvm-min-tblgen
