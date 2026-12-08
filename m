From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_ocamlPackages.asn1-combinators:_0.3.3_=E2=86=92_0.4?= =?utf-8?q?.0?=
Date: Tue, 08 Dec 2026 14:09:38 +0000
Message-ID: <599306.patch.44117be2034c@nixpkgs.nixlore.dev>
In-Reply-To: <599306@nixpkgs.nixlore.dev>
References: <599306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599306/commits/44117be2034c99e91de6cb9806b1f69cc79941d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/asn1-combinators/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/asn1-combinators/default.nix b/pkgs/development/ocaml-modules/asn1-combinators/default.nix
index 0a2f4a34f6fe..a88eac7c9a1e 100644
--- a/pkgs/development/ocaml-modules/asn1-combinators/default.nix
+++ b/pkgs/development/ocaml-modules/asn1-combinators/default.nix
@@ -11,11 +11,11 @@ buildDunePackage (finalAttrs: {
   minimalOCamlVersion = "4.13.0";
 
   pname = "asn1-combinators";
-  version = "0.3.3";
+  version = "0.4.0";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-asn1-combinators/releases/download/v${finalAttrs.version}/asn1-combinators-${finalAttrs.version}.tbz";
-    hash = "sha256-9NFZqL2nw7GGpIAUSOh5zO0TZ5nGiuxR+zc85OEoSxE=";
+    hash = "sha256-v5yqAcMDEqQAnKo+ZU4Ba+fJn8L+/NTUty+zLBAqBbY=";
   };
 
   propagatedBuildInputs = [ ptime ];
