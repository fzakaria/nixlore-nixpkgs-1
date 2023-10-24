From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir-ls: 0.17.1 -> 0.17.2
Date: Tue, 24 Oct 2023 07:36:53 +0000
Message-ID: <263086.patch.768ae15f8395@nixpkgs.nixlore.dev>
In-Reply-To: <263086@nixpkgs.nixlore.dev>
References: <263086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263086/commits/768ae15f8395c7aa104561b284dda7764cf78a63
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/elixir-ls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/elixir-ls/default.nix b/pkgs/development/beam-modules/elixir-ls/default.nix
index 393c55177464..e11672ce472e 100644
--- a/pkgs/development/beam-modules/elixir-ls/default.nix
+++ b/pkgs/development/beam-modules/elixir-ls/default.nix
@@ -4,12 +4,12 @@
 
 let
   pname = "elixir-ls";
-  version = "0.17.1";
+  version = "0.17.2";
   src = fetchFromGitHub {
     owner = "elixir-lsp";
     repo = "elixir-ls";
     rev = "v${version}";
-    hash = "sha256-xC6JfhqUNnTqKh1jEm3WshFB69ne97lZGVqlEUbDkk4=";
+    hash = "sha256-uWNBUHdXahOrwCA+lnq6s5rj9wjcNV+AXSk319SuVQs=";
     fetchSubmodules = true;
   };
 in
