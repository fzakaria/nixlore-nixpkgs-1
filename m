From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.jasmin: 2024.07.2 -> 2025.02.0
Date: Tue, 25 Feb 2025 13:08:48 +0000
Message-ID: <385012.patch.a896c1b22789@nixpkgs.nixlore.dev>
In-Reply-To: <385012@nixpkgs.nixlore.dev>
References: <385012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385012/commits/a896c1b22789a4f75d39306fddbedfb33558edb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/jasmin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/jasmin/default.nix b/pkgs/development/coq-modules/jasmin/default.nix
index 6b143bbd8d51..0f342475527a 100644
--- a/pkgs/development/coq-modules/jasmin/default.nix
+++ b/pkgs/development/coq-modules/jasmin/default.nix
@@ -17,11 +17,11 @@ mkCoqDerivation {
     with lib.versions;
     lib.switch [ coq.version mathcomp.version ] [
       { cases = [ (range "8.18" "8.20") (range "2.2" "2.3") ];
-        out = "2024.07.2"; }
+        out = "2025.02.0"; }
     ] null;
   releaseRev = v: "v${v}";
 
-  release."2024.07.2".sha256 = "sha256-aF8SYY5jRxQ6iEr7t6mRN3BEmIDhJ53PGhuZiJGB+i8=";
+  release."2025.02.0".sha256 = "sha256-Jlf0+VPuYWXdWyKHKHSp7h/HuCCp4VkcrgDAmh7pi5s=";
 
   propagatedBuildInputs = [
     mathcomp-algebra-tactics
