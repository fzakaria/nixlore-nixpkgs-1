From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/ocaml-modules/menhir/lib.nix
Date: Wed, 21 Feb 2024 19:54:13 +0000
Message-ID: <290480.patch.e8ee3b0a9b51@nixpkgs.nixlore.dev>
In-Reply-To: <290480@nixpkgs.nixlore.dev>
References: <290480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290480/commits/e8ee3b0a9b518f2662e9c2afa54b50698605fdf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/menhir/lib.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
index 65647c4ad02c..a694c7a54c3c 100644
--- a/pkgs/development/ocaml-modules/menhir/lib.nix
+++ b/pkgs/development/ocaml-modules/menhir/lib.nix
@@ -3,7 +3,6 @@
 buildDunePackage rec {
   pname = "menhirLib";
   version = "20231231";
-  
   minimalOCamlVersion = "4.03";
 
   src = fetchFromGitLab {
