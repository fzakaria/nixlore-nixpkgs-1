From: "Lucie" <135951230+lweqx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.coq-elpi: 2.5.0 -> 2.5.2
Date: Mon, 12 May 2025 13:23:05 +0000
Message-ID: <406451.patch.875559d53830@nixpkgs.nixlore.dev>
In-Reply-To: <406451@nixpkgs.nixlore.dev>
References: <406451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406451/commits/875559d5383020a461cb656ce3dccb2687ae2de2
X-GitHub-Login: lweqx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-elpi/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index 3fc2225e157a..9c555dce51e8 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -72,11 +72,11 @@ let
     defaultVersion = lib.switch coq.coq-version [
       {
         case = "9.0";
-        out = "2.5.0";
+        out = "2.5.2";
       }
       {
         case = "8.20";
-        out = "2.5.0";
+        out = "2.5.2";
       }
       {
         case = "8.19";
@@ -115,6 +115,7 @@ let
         out = "1.6.3_8.11";
       }
     ] null;
+    release."2.5.2".sha256 = "sha256-lLzjPrbVB3rrqox528YiheUb0u89R84Xmrgkn0oplOs=";
     release."2.5.0".sha256 = "sha256-Z5xjO83X/ZoTQlWnVupGXPH3HuJefr57Kv128I0dltg=";
     release."2.4.0".sha256 = "sha256-W2+vVGExLLux8e0nSZESSoMVvrLxhL6dmXkb+JuKiqc=";
     release."2.2.0".sha256 = "sha256-rADEoqTXM7/TyYkUKsmCFfj6fjpWdnZEOK++5oLfC/I=";
