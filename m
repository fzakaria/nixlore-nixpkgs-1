From: "Patrick Poitras" <42386710+Patrick-Poitras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add package metadata for ocamlmerlin
Date: Thu, 10 Apr 2025 06:00:11 +0000
Message-ID: <397595.patch.d955c1356700@nixpkgs.nixlore.dev>
In-Reply-To: <397595@nixpkgs.nixlore.dev>
References: <397595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397595/commits/d955c135670060d0530fc71a6e3ec071c9d1260d
X-GitHub-Login: Patrick-Poitras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/merlin/4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index 660fe6671625..51330e53d367 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -95,6 +95,7 @@ buildDunePackage {
     description = "Editor-independent tool to ease the development of programs in OCaml";
     homepage = "https://github.com/ocaml/merlin";
     license = licenses.mit;
+    mainPackage = "ocamlmerlin";
     maintainers = [
       maintainers.vbgl
       maintainers.sternenseemann
