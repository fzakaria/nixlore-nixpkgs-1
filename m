From: "Patrick Poitras" <42386710+Patrick-Poitras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.merlin add meta.mainProgram
Date: Thu, 10 Apr 2025 06:00:12 +0000
Message-ID: <397595.patch.d6dca9ef4bf5@nixpkgs.nixlore.dev>
In-Reply-To: <397595@nixpkgs.nixlore.dev>
References: <397595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397595/commits/d6dca9ef4bf518740dd918097a04b83ba7f408e7
X-GitHub-Login: Patrick-Poitras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/development/tools/ocaml/merlin/4.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index 51330e53d367..a7673d2427ff 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -95,7 +95,7 @@ buildDunePackage {
     description = "Editor-independent tool to ease the development of programs in OCaml";
     homepage = "https://github.com/ocaml/merlin";
     license = licenses.mit;
-    mainPackage = "ocamlmerlin";
+    mainProgram = "ocamlmerlin";
     maintainers = [
       maintainers.vbgl
       maintainers.sternenseemann
