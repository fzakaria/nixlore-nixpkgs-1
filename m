From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lem: 2022-12-10 -> 2025-03-13
Date: Sun, 16 Mar 2025 00:52:41 +0000
Message-ID: <390264.patch.dc5e8bfd2fbb@nixpkgs.nixlore.dev>
In-Reply-To: <390264@nixpkgs.nixlore.dev>
References: <390264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390264/commits/dc5e8bfd2fbb3c5d6034a51c9742ae360b2fe2e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lem/default.nix b/pkgs/development/ocaml-modules/lem/default.nix
index 6c1ff08f44dd..8a2ac28d8289 100644
--- a/pkgs/development/ocaml-modules/lem/default.nix
+++ b/pkgs/development/ocaml-modules/lem/default.nix
@@ -16,13 +16,13 @@ lib.throwIfNot (lib.versionAtLeast ocaml.version "4.07")
   stdenv.mkDerivation
   rec {
     pname = "ocaml${ocaml.version}-lem";
-    version = "2022-12-10";
+    version = "2025-03-13";
 
     src = fetchFromGitHub {
       owner = "rems-project";
       repo = "lem";
       rev = version;
-      hash = "sha256-ZQgcuIVRkJS0KtpzjbO4OPHGg6B0TadWA6XpRir30y8=";
+      hash = "sha256-ZV2OiFonMlNzqtsumMQ8jzY9/ATaZxiNHZ7JzOfGluY=";
     };
 
     nativeBuildInputs = [
