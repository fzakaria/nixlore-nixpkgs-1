From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obelisk: 0.8.0 -> 0.8.1
Date: Mon, 24 Mar 2025 09:09:34 +0000
Message-ID: <392661.patch.d7301807dd3e@nixpkgs.nixlore.dev>
In-Reply-To: <392661@nixpkgs.nixlore.dev>
References: <392661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392661/commits/d7301807dd3ea79235433c87ff1505e5d29f6949
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/obelisk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/obelisk/default.nix b/pkgs/development/tools/ocaml/obelisk/default.nix
index 1e0b6542a1ef..59aead87d7d1 100644
--- a/pkgs/development/tools/ocaml/obelisk/default.nix
+++ b/pkgs/development/tools/ocaml/obelisk/default.nix
@@ -7,13 +7,13 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "obelisk";
-  version = "0.8.0";
+  version = "0.8.1";
   duneVersion = "3";
   src = fetchFromGitHub {
     owner = "Lelio-Brun";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-neN1s9GG+GKTs1iksHGWKGvWQrZOLrXyj9XJw9XLiNQ=";
+    sha256 = "sha256-JJ8k9/6awKZH87T9Ut8x/hlshiUI6sy2fZtY6x2dIIk=";
   };
 
   strictDeps = true;
