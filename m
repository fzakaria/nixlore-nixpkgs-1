From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/ocaml/obelisk/default.nix
Date: Mon, 24 Mar 2025 09:09:35 +0000
Message-ID: <392661.patch.4edb4b5cb60f@nixpkgs.nixlore.dev>
In-Reply-To: <392661@nixpkgs.nixlore.dev>
References: <392661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392661/commits/4edb4b5cb60f807eef6eb06b9c562baac12411fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/obelisk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/obelisk/default.nix b/pkgs/development/tools/ocaml/obelisk/default.nix
index 59aead87d7d1..7a24d014a733 100644
--- a/pkgs/development/tools/ocaml/obelisk/default.nix
+++ b/pkgs/development/tools/ocaml/obelisk/default.nix
@@ -8,7 +8,6 @@
 ocamlPackages.buildDunePackage rec {
   pname = "obelisk";
   version = "0.8.1";
-  duneVersion = "3";
   src = fetchFromGitHub {
     owner = "Lelio-Brun";
     repo = pname;
