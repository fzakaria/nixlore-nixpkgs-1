From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] ocamlPackages.cohttp: remove duneVersion
Date: Tue, 27 May 2025 20:10:14 +0000
Message-ID: <411517.patch.3c75a5e1881d@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517/commits/3c75a5e1881dc5ebe5efed6f93603666ae543c65
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/lwt-jsoo.nix | 2 --
 pkgs/development/ocaml-modules/cohttp/lwt-unix.nix | 2 --
 pkgs/development/ocaml-modules/cohttp/lwt.nix      | 2 --
 pkgs/development/ocaml-modules/cohttp/top.nix      | 2 --
 4 files changed, 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cohttp/lwt-jsoo.nix b/pkgs/development/ocaml-modules/cohttp/lwt-jsoo.nix
index 789466fa9410..cf75b2387ee2 100644
--- a/pkgs/development/ocaml-modules/cohttp/lwt-jsoo.nix
+++ b/pkgs/development/ocaml-modules/cohttp/lwt-jsoo.nix
@@ -15,8 +15,6 @@ buildDunePackage {
   pname = "cohttp-lwt-jsoo";
   inherit (cohttp-lwt) version src;
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [
     cohttp
     cohttp-lwt
diff --git a/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix b/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
index c8a77b57536f..55481aca03de 100644
--- a/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
+++ b/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
@@ -16,8 +16,6 @@ buildDunePackage {
   pname = "cohttp-lwt-unix";
   inherit (cohttp-lwt) version src;
 
-  duneVersion = "3";
-
   buildInputs = [
     cmdliner
     ppx_sexp_conv
diff --git a/pkgs/development/ocaml-modules/cohttp/lwt.nix b/pkgs/development/ocaml-modules/cohttp/lwt.nix
index 1ecd7569ed37..65bd50e4b61e 100644
--- a/pkgs/development/ocaml-modules/cohttp/lwt.nix
+++ b/pkgs/development/ocaml-modules/cohttp/lwt.nix
@@ -16,8 +16,6 @@ buildDunePackage {
     src
     ;
 
-  duneVersion = "3";
-
   buildInputs = [ ppx_sexp_conv ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/cohttp/top.nix b/pkgs/development/ocaml-modules/cohttp/top.nix
index 1ed6de0b304c..a2561684e014 100644
--- a/pkgs/development/ocaml-modules/cohttp/top.nix
+++ b/pkgs/development/ocaml-modules/cohttp/top.nix
@@ -4,8 +4,6 @@ buildDunePackage {
   pname = "cohttp-top";
   inherit (cohttp) version src;
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [ cohttp ];
 
   doCheck = true;
