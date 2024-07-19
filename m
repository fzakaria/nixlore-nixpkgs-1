From: "Bintang Adiputra Pratama" <bintangadiputra@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapper: 4.4.4 -> 4.4.5
Date: Fri, 19 Jul 2024 13:55:01 +0000
Message-ID: <328441.patch.70c4d26d6721@nixpkgs.nixlore.dev>
In-Reply-To: <328441@nixpkgs.nixlore.dev>
References: <328441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328441/commits/70c4d26d672165f8d40c9878be46b8147560a1d6
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/keymapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/keymapper/default.nix b/pkgs/tools/inputmethods/keymapper/default.nix
index 191ffc14a8ad..432fa4a6749c 100644
--- a/pkgs/tools/inputmethods/keymapper/default.nix
+++ b/pkgs/tools/inputmethods/keymapper/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keymapper";
-  version = "4.4.4";
+  version = "4.4.5";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "keymapper";
     rev = finalAttrs.version;
-    hash = "sha256-TNUln6K8iECtucCLZ7NIFqVsHX/FS32otabxmuRANq8=";
+    hash = "sha256-7GFg/QS5s8VMZTBr11jocPHsCDv123I3v4JJL9hYbeg=";
   };
 
   # all the following must be in nativeBuildInputs
