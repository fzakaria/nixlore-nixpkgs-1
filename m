From: "Daniel Vianna" <1708810+dmvianna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] version bump to 0.50.50
Date: Mon, 22 Jan 2024 07:04:54 +0000
Message-ID: <282806.patch.a8711733446d@nixpkgs.nixlore.dev>
In-Reply-To: <282806@nixpkgs.nixlore.dev>
References: <282806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282806/commits/a8711733446d40b30b9cf144cd396075c35fd0d0
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airbyte/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ai/airbyte/package.nix b/pkgs/by-name/ai/airbyte/package.nix
index b3508f8aadcd..22c37874e06b 100644
--- a/pkgs/by-name/ai/airbyte/package.nix
+++ b/pkgs/by-name/ai/airbyte/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "airbyte";
-  version = "v0.50.44";
+  version = "v0.50.50";
 
   src = fetchFromGitHub {
     owner = "airbytehq";
     repo = pname;
     rev = version;
-    hash = "sha256-0urotetI/y3iuRo00SGuuST3dbdZAzoQPR/Pva2PJKU=";
+    hash = "sha256-FV6mz9354gd0YYG385DAN1v/SG2e+NNqEStnAub2Zac=";
   };
 
   base_github_url = "https://raw.githubusercontent.com/airbytehq/airbyte-platform/${
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   docker-compose-yaml = fetchurl {
     url = base_github_url + "docker-compose.yaml";
-    hash = "sha256-mYfKGNlKWG3c+Re52VouQa3uJLj5+mA7QY1+Cvnz21A=";
+    hash = "sha256-c+/daTFmc6B/aPTmhgvqAQjhClZF79HOykJCs+MkBPM=";
   };
 
   docker-compose-debug-yaml = fetchurl {
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   dot-env = fetchurl {
     url = base_github_url + ".env";
-    hash = "sha256-aNWpaDG1tMlycpGYPEa8FqSJzkxdzzgpUMfZ8W7P+ao=";
+    hash = "sha256-ihDmLc9oXItBIE0Cj5gLznejsNcqyYWy8kbUm5fm7Lw=";
   };
 
   dot-env-dev = fetchurl {
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
 
   flags = fetchurl {
     url = base_github_url + "flags.yml";
-    hash = "sha256-r73o3CTq/A/DeyD89cQ+u/RHqcZtD5HSsC2bomN0Tt0=";
+    hash = "sha256-5OkCrhOlU9oxztGII314yuI3/QY+XxWDiyoiqNFFGp4=";
   };
 
   temporal-yaml = fetchurl {
