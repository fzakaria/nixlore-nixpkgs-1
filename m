From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emilua: 0.6.0 -> 0.7.2
Date: Wed, 24 Apr 2024 00:08:04 +0000
Message-ID: <306418.patch.92e0923b31a4@nixpkgs.nixlore.dev>
In-Reply-To: <306418@nixpkgs.nixlore.dev>
References: <306418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306418/commits/92e0923b31a4c5c700830c7cf025ad4ec1db34bd
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index 0592776973d9..c2179fc062a6 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "emilua";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitLab {
       owner = "emilua";
       repo = "emilua";
       rev = "v${version}";
-      hash = "sha256-ox9pvHa1oYSAuNtYARPQdT3Erk9X7woQWIm2tVlboWU=";
+      hash = "sha256-gt+THEr3nilweDEDmEMwIsU4i9own4ICJlZD+z8XWRQ=";
   };
 
   buildInputs = [
