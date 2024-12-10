From: "Melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slskd: 0.21.4 -> 0.22.0 (#364051)
Date: Tue, 10 Dec 2024 23:29:43 +0000
Message-ID: <364062.patch.4030ab65527c@nixpkgs.nixlore.dev>
In-Reply-To: <364062@nixpkgs.nixlore.dev>
References: <364062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364062/commits/4030ab65527c739db55cb52817dc7dbef33fb361
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97a25d0b58eb9cabe3970eb40ba3b865d94cf8eb)
---
 pkgs/by-name/sl/slskd/deps.nix    | 8 ++++----
 pkgs/by-name/sl/slskd/package.nix | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sl/slskd/deps.nix b/pkgs/by-name/sl/slskd/deps.nix
index b8c20742efa6..ff87833869b7 100644
--- a/pkgs/by-name/sl/slskd/deps.nix
+++ b/pkgs/by-name/sl/slskd/deps.nix
@@ -810,13 +810,13 @@
   })
   (fetchNuGet {
     pname = "StyleCop.Analyzers";
-    version = "1.2.0-beta.435";
-    hash = "sha256-XufJWNfjDQvw3LJhIf6nHFJOfAla3wfPFLoRsRX4OTY=";
+    version = "1.2.0-beta.556";
+    hash = "sha256-97YYQcr5vZxTvi36608eUkA1wb6xllZQ7UcXbjrYIfU=";
   })
   (fetchNuGet {
     pname = "StyleCop.Analyzers.Unstable";
-    version = "1.2.0.435";
-    hash = "sha256-sKb7IwKT+Yb1L/Mh8ZFyGMU63W7C+SCsECkx4YmCZMs=";
+    version = "1.2.0.556";
+    hash = "sha256-aVop7a9r+X2RsZETgngBm3qQPEIiPBWgHzicGSTEymc=";
   })
   (fetchNuGet {
     pname = "Swashbuckle.AspNetCore";
diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
index f7ffdb02d4db..4f527537439e 100644
--- a/pkgs/by-name/sl/slskd/package.nix
+++ b/pkgs/by-name/sl/slskd/package.nix
@@ -18,13 +18,13 @@ let
 in
 buildDotnetModule rec {
   pname = "slskd";
-  version = "0.21.4";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "slskd";
     repo = "slskd";
     rev = "refs/tags/${version}";
-    hash = "sha256-9EKlCmc+zdiuEPa8YNjoQ3QLTy8vt2qcZ+6D0sWgwEU=";
+    hash = "sha256-qRK6O2f9nbjmcTN3fr5xZDlCiTgX6m1iz2VYVBOLWaU=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,7 @@ buildDotnetModule rec {
     name = "${pname}-${version}-npm-deps";
     inherit src;
     sourceRoot = "${src.name}/${npmRoot}";
-    hash = "sha256-WANoxgPbBoMx6o8fjhSTsKBRZadO2QaeErMMMXk0tgE=";
+    hash = "sha256-eCHYPkE8eJKg0IX7hN9Wm9HsWKUFPW5T4e+o6N0CsNc=";
   };
 
   projectFile = "slskd.sln";
