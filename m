From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_coqPackages.interval:_4.11.0_=E2=86=92_4.11.1?=
Date: Fri, 21 Mar 2025 21:03:02 +0000
Message-ID: <391945.patch.0e938fffee0c@nixpkgs.nixlore.dev>
In-Reply-To: <391945@nixpkgs.nixlore.dev>
References: <391945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391945/commits/0e938fffee0c3135806b2760eddebeec15beb3b6
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/interval/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
index e29863c2283c..2317d04a398b 100644
--- a/pkgs/development/coq-modules/interval/default.nix
+++ b/pkgs/development/coq-modules/interval/default.nix
@@ -22,7 +22,7 @@ mkCoqDerivation rec {
     lib.switch coq.coq-version [
       {
         case = range "8.13" "8.20";
-        out = "4.11.0";
+        out = "4.11.1";
       }
       {
         case = range "8.12" "8.19";
@@ -57,6 +57,7 @@ mkCoqDerivation rec {
         out = "3.3.0";
       }
     ] null;
+  release."4.11.1".sha256 = "sha256-QWZvU468rOhK796xCCEawW6rhCRTPnE0iLll9ynKflo=";
   release."4.11.0".sha256 = "sha256-vPwa4zSjyvxHLGDoNaBnHV2pb77dnQFbC50BL80fcvE=";
   release."4.10.0".sha256 = "sha256-MZJVoKGLXjDabdv9BuUSK1L9z1cubzC9cqVuWevKIXQ=";
   release."4.9.0".sha256 = "sha256-+5NppyQahcc1idGu/U3B+EIWuZz2L3/oY7dIJR6pitE=";
