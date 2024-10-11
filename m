From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] comby: do not depend on opium
Date: Fri, 11 Oct 2024 20:01:28 +0000
Message-ID: <347977.patch.1e3c6d3c215f@nixpkgs.nixlore.dev>
In-Reply-To: <347977@nixpkgs.nixlore.dev>
References: <347977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347977/commits/1e3c6d3c215f396b0c2e30816cb52b58ecd0bafe
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/comby/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
index 4299c122109a..49532070b2b4 100644
--- a/pkgs/development/tools/comby/default.nix
+++ b/pkgs/development/tools/comby/default.nix
@@ -79,7 +79,6 @@ mkCombyPackage {
     ocamlPackages.patience_diff
     ocamlPackages.toml
     ocamlPackages.cohttp-lwt-unix
-    ocamlPackages.opium
     ocamlPackages.textutils
     ocamlPackages.jst-config
     ocamlPackages.parany
