From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_coqPackages.compcert:_3.14_=E2=86=92_3.15?=
Date: Fri, 20 Dec 2024 18:12:37 +0000
Message-ID: <366887.patch.5a5665ad539e@nixpkgs.nixlore.dev>
In-Reply-To: <366887@nixpkgs.nixlore.dev>
References: <366887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366887/commits/5a5665ad539ef6a75b9e5c850439651e633c84cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a04ba402ddf61b336295cd5621889d9873c285c1)
---
 pkgs/development/coq-modules/compcert/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/compcert/default.nix b/pkgs/development/coq-modules/compcert/default.nix
index 4adfa5698cf8..b24a2ea37176 100644
--- a/pkgs/development/coq-modules/compcert/default.nix
+++ b/pkgs/development/coq-modules/compcert/default.nix
@@ -42,7 +42,7 @@ let
       lib.switch coq.version [
         {
           case = range "8.14" "8.20";
-          out = "3.14";
+          out = "3.15";
         }
         {
           case = isEq "8.13";
@@ -67,6 +67,7 @@ let
       "3.13".sha256 = "sha256-ZedxgEPr1ZgKIcyhQ6zD1l2xr6RDNNUYq/4ZyR6ojM4=";
       "3.13.1".sha256 = "sha256-ldXbuzVB0Z+UVTd5S4yGSg6oRYiKbXLMmUZcQsJLcns=";
       "3.14".sha256 = "sha256-QXJMpp/BaPiK5okHeo2rcmXENToXKjB51UqljMHTDgw=";
+      "3.15".sha256 = "sha256-QFTueGZd0hAWUj+c5GZL/AyNpfN4FuJiIzCICmwRXJ8=";
     };
 
     strictDeps = true;
