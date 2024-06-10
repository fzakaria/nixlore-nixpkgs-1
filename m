From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/ocaml-modules/memprof-limits/default.nix
Date: Mon, 10 Jun 2024 13:42:51 +0000
Message-ID: <318800.patch.d8d0602d9109@nixpkgs.nixlore.dev>
In-Reply-To: <318800@nixpkgs.nixlore.dev>
References: <318800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318800/commits/d8d0602d91099eab7c0a5c50c116201a36528d53
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/ocaml-modules/memprof-limits/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
index 906bf9135c60..722cea35e773 100644
--- a/pkgs/development/ocaml-modules/memprof-limits/default.nix
+++ b/pkgs/development/ocaml-modules/memprof-limits/default.nix
@@ -17,7 +17,7 @@ buildDunePackage rec {
     homepage = "https://ocaml.org/p/memprof-limits/latest";
     description =
       "Memory limits, allocation limits, and thread cancellation for OCaml";
-    liscense = licenses.lgpl3;
+    license = licenses.lgpl3;
     maintainers = with maintainers; [ alizter ];
   };
 }
