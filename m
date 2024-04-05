From: "not_leader" <73873702+not-leader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] qpakman: prepend 0- to version name
Date: Fri, 05 Apr 2024 16:20:04 +0000
Message-ID: <301876.patch.5d86a256a787@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876/commits/5d86a256a78756080a18331a653825955dc8f284
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/qp/qpakman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
index 2c842f83b4d8..56b9af90fe66 100644
--- a/pkgs/by-name/qp/qpakman/package.nix
+++ b/pkgs/by-name/qp/qpakman/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation {
   pname = "qpakman";
-  version = "unstable-2024-03-07";
+  version = "0-unstable-2024-03-07";
 
   src = fetchFromGitHub {
     owner = "fhomolka";
