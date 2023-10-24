From: "ineol" <leo.lveb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/coq-modules/iris-named-props/default.nix
Date: Tue, 24 Oct 2023 09:44:32 +0000
Message-ID: <263100.patch.79493e2cb27b@nixpkgs.nixlore.dev>
In-Reply-To: <263100@nixpkgs.nixlore.dev>
References: <263100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263100/commits/79493e2cb27b4eb192a6ae397b1ad0181ded7eea
X-GitHub-Login: ineol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/coq-modules/iris-named-props/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/iris-named-props/default.nix b/pkgs/development/coq-modules/iris-named-props/default.nix
index bb1daa91b1f4..c4d167750432 100644
--- a/pkgs/development/coq-modules/iris-named-props/default.nix
+++ b/pkgs/development/coq-modules/iris-named-props/default.nix
@@ -8,10 +8,7 @@ mkCoqDerivation rec {
     { case = range "8.16" "8.18";  out = "2023-08-14"; }
   ] null;
   release."2023-08-14".sha256 = "sha256-gu9qOdHO0qJ2B9Y9Vf66q08iNJcfuECJO66fizFB08g=";
-  releaseRev = v: lib.switch v [
-    { case = "2023-08-14";
-      out  = "ca1871dd33649f27257a0fbf94076acc80ecffbc"; }
-  ] null;
+  release."2023-08-14".rev = "ca1871dd33649f27257a0fbf94076acc80ecffbc";
   propagatedBuildInputs = [ iris ];
   meta = {
     description = "Named props for Iris";
