From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minimalOCamlVersion
Date: Wed, 14 Feb 2024 13:14:17 +0000
Message-ID: <288786.patch.c1eceba049b0@nixpkgs.nixlore.dev>
In-Reply-To: <288786@nixpkgs.nixlore.dev>
References: <288786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288786/commits/c1eceba049b0beb7e2b79079233cb90c482bf855
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ninja_utils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ninja_utils/default.nix b/pkgs/development/ocaml-modules/ninja_utils/default.nix
index 914a3a828d10..2510cc93abbc 100644
--- a/pkgs/development/ocaml-modules/ninja_utils/default.nix
+++ b/pkgs/development/ocaml-modules/ninja_utils/default.nix
@@ -4,6 +4,8 @@ buildDunePackage rec {
   pname = "ninja_utils";
   version = "0.9.0";
 
+  minimalOCamlVersion = "4.12";
+
   src = fetchzip {
     url = "https://github.com/CatalaLang/ninja_utils/archive/refs/tags/${version}.tar.gz";
     hash = "sha256-VSj1IXfczoI3lSAtOqQPIqsxX+HgyxKzlssKd7By/Lo=";
