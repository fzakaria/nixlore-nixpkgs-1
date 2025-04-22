From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages_8_20.coq-hammer: init at v1.3.2
Date: Tue, 22 Apr 2025 13:59:51 +0000
Message-ID: <400855.patch.7c1ef2ca629a@nixpkgs.nixlore.dev>
In-Reply-To: <400855@nixpkgs.nixlore.dev>
References: <400855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400855/commits/7c1ef2ca629a13e772f8903236a56330fc0734a0
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-hammer/tactics.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/coq-modules/coq-hammer/tactics.nix b/pkgs/development/coq-modules/coq-hammer/tactics.nix
index 893c8eb81b1a..49052b9ddf10 100644
--- a/pkgs/development/coq-modules/coq-hammer/tactics.nix
+++ b/pkgs/development/coq-modules/coq-hammer/tactics.nix
@@ -12,6 +12,10 @@ let
   defaultVersion =
     with lib.versions;
     lib.switch coq.coq-version [
+      {
+        case = "8.20";
+        out = "1.3.2+8.20";
+      }
       {
         case = "8.19";
         out = "1.3.2+8.19";
@@ -31,6 +35,7 @@ let
     ] null;
 
   release = {
+    "1.3.2+8.20".sha256 = "sha256-RuX2aInSjwebs/aEOoisNxqcIPqDA2kWehN9tFYqOx4=";
     "1.3.2+8.19".sha256 = "sha256-Zd7piAWlKPAZKEz7HVWxhnzOLbA/eR9C/E0T298MJVY=";
     "1.3.2+8.18".sha256 = "sha256-D+tQ+1YrSbbqc54U5UlxW1Hhly49TB2pu1LEPL2Eo64=";
     "1.3.2+8.17".sha256 = "sha256-2fw66z3yFKs5g+zNCeYXiEyxPzjUr+lGDciiQiuuMAs=";
