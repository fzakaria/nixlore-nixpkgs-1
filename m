From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obelisk: 0.7.0 -> 0.8.0
Date: Sat, 08 Mar 2025 19:50:19 +0000
Message-ID: <388281.patch.2325d58334b5@nixpkgs.nixlore.dev>
In-Reply-To: <388281@nixpkgs.nixlore.dev>
References: <388281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388281/commits/2325d58334b52ef21c375df0b17b466bf727335c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/obelisk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/obelisk/default.nix b/pkgs/development/tools/ocaml/obelisk/default.nix
index 0d1599150421..1e0b6542a1ef 100644
--- a/pkgs/development/tools/ocaml/obelisk/default.nix
+++ b/pkgs/development/tools/ocaml/obelisk/default.nix
@@ -7,13 +7,13 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "obelisk";
-  version = "0.7.0";
+  version = "0.8.0";
   duneVersion = "3";
   src = fetchFromGitHub {
     owner = "Lelio-Brun";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-M/pQvuS8hlpeqd6QBDTHQzqIVFIqGUfj0igVPW2Xwwc=";
+    sha256 = "sha256-neN1s9GG+GKTs1iksHGWKGvWQrZOLrXyj9XJw9XLiNQ=";
   };
 
   strictDeps = true;
