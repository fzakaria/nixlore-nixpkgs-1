From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_coqPackages.compcert:_3.14_=E2=86=92_3.15?=
Date: Fri, 13 Dec 2024 14:34:58 +0000
Message-ID: <364936.patch.a04ba402ddf6@nixpkgs.nixlore.dev>
In-Reply-To: <364936@nixpkgs.nixlore.dev>
References: <364936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364936/commits/a04ba402ddf61b336295cd5621889d9873c285c1
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
