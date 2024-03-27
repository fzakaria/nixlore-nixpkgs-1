From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_alt-ergo:_2.5.2_=E2=86=92_2.5.3?=
Date: Wed, 27 Mar 2024 05:30:41 +0000
Message-ID: <299415.patch.34bd1e7b9808@nixpkgs.nixlore.dev>
In-Reply-To: <299415@nixpkgs.nixlore.dev>
References: <299415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299415/commits/34bd1e7b9808b12e33b26e814a61c8e986b83a2f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2664f3af579af29779fe82fb5252a4f53d846c8d)
---
 pkgs/applications/science/logic/alt-ergo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/alt-ergo/default.nix b/pkgs/applications/science/logic/alt-ergo/default.nix
index bc8c6ae48587..d611235c666d 100644
--- a/pkgs/applications/science/logic/alt-ergo/default.nix
+++ b/pkgs/applications/science/logic/alt-ergo/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "alt-ergo";
-  version = "2.5.2";
+  version = "2.5.3";
 
   src = fetchurl {
     url = "https://github.com/OCamlPro/alt-ergo/releases/download/v${version}/alt-ergo-${version}.tbz";
-    hash = "sha256-9GDBcBH49sheO5AjmDsznMEbw0JSrnSOcIIRN40/aJU=";
+    hash = "sha256-tmWLZBLfdmfYlCQq+zcUneeueDAE6AJeZMy8kfNCC04=";
   };
 in
 
