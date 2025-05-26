From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_coqPackages.ElmExtraction:_0.1.0_=E2=86=92_0.1.1?=
Date: Mon, 26 May 2025 15:00:08 +0000
Message-ID: <411133.patch.03440b1a9a5d@nixpkgs.nixlore.dev>
In-Reply-To: <411133@nixpkgs.nixlore.dev>
References: <411133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411133/commits/03440b1a9a5d96655c95698cf2ac581517d86b09
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eba9d2028ca08c67af1b5d7eb70d6feac91ee8cc)
---
 pkgs/development/coq-modules/ElmExtraction/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/ElmExtraction/default.nix b/pkgs/development/coq-modules/ElmExtraction/default.nix
index cb4bc717f1d2..3116eb98b251 100644
--- a/pkgs/development/coq-modules/ElmExtraction/default.nix
+++ b/pkgs/development/coq-modules/ElmExtraction/default.nix
@@ -25,15 +25,16 @@ mkCoqDerivation {
       [
         {
           cases = [
-            (range "8.17" "8.20")
+            (range "8.17" "9.0")
             (range "1.3.1" "1.3.4")
           ];
-          out = "0.1.0";
+          out = "0.1.1";
         }
       ]
       null;
 
   release."0.1.0".sha256 = "EWjubBHsxAl2HuRAfJI3B9qzP2mj89eh0CUc8y7/7Ds=";
+  release."0.1.1".sha256 = "SDSyXqtOQlW9m9yH8OC909fsC/ePhKkSiY+BoQE76vk=";
 
   releaseRev = v: "v${v}";
 
