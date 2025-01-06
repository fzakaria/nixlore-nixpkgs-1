From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.merlin: fix build
Date: Mon, 06 Jan 2025 07:43:51 +0000
Message-ID: <371361.patch.7b32c640f8fd@nixpkgs.nixlore.dev>
In-Reply-To: <371361@nixpkgs.nixlore.dev>
References: <371361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371361/commits/7b32c640f8fdb79afa4db5f499e980b9ac4b33b0
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/merlin/fix-paths.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/merlin/fix-paths.patch b/pkgs/development/tools/ocaml/merlin/fix-paths.patch
index 05fafacc09c0..f567abf3d837 100644
--- a/pkgs/development/tools/ocaml/merlin/fix-paths.patch
+++ b/pkgs/development/tools/ocaml/merlin/fix-paths.patch
@@ -5,7 +5,7 @@
          match cfg with
          | Dot_merlin ->
 -          let prog = "dot-merlin-reader" in
-+          let prog = "@dot_merlin_reader@" in
++          let prog = "@dot-merlin-reader@" in
            prog, [| prog |]
          | Dune ->
 -          let prog = "dune" in
