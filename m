From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/ocaml-modules/menhir/lib.nix
Date: Wed, 21 Feb 2024 19:54:11 +0000
Message-ID: <290480.patch.4d356dacec66@nixpkgs.nixlore.dev>
In-Reply-To: <290480@nixpkgs.nixlore.dev>
References: <290480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290480/commits/4d356dacec66632604fd29f07cb4a2430686b06a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/menhir/lib.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
index 667435764c61..7d3d5fde9888 100644
--- a/pkgs/development/ocaml-modules/menhir/lib.nix
+++ b/pkgs/development/ocaml-modules/menhir/lib.nix
@@ -3,6 +3,8 @@
 buildDunePackage rec {
   pname = "menhirLib";
   version = "20231231";
+  
+  minimalOCamlVersion = "4.03";
 
   src = fetchFromGitLab {
     domain = "gitlab.inria.fr";
