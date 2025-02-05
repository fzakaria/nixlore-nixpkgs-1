From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencomposite: 0-unstable-2024-12-26 -> 0-unstable-2025-01-23
Date: Wed, 05 Feb 2025 11:38:47 +0000
Message-ID: <379577.patch.becb721cbf67@nixpkgs.nixlore.dev>
In-Reply-To: <379577@nixpkgs.nixlore.dev>
References: <379577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379577/commits/becb721cbf6766de9d6134489255f6f32cc44340
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25980a399b7ec0a3a3405c91f40f4bc99a180a83)
---
 pkgs/by-name/op/opencomposite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
index 5e74363d0773..620f58daf5d8 100644
--- a/pkgs/by-name/op/opencomposite/package.nix
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation {
   pname = "opencomposite";
-  version = "0-unstable-2024-12-26";
+  version = "0-unstable-2025-01-23";
 
   src = fetchFromGitLab {
     owner = "znixian";
     repo = "OpenOVR";
-    rev = "effe0a8783937c5a3cfe7a72cf6f81152150b6cb";
+    rev = "d37c9e7a4bc41f2b636282064eb39efb9e50d48b";
     fetchSubmodules = true;
-    hash = "sha256-SV8E+4qu5J7MueHmdsdTDKNx4CH085fidgIJyewj8RQ=";
+    hash = "sha256-Bc+lQdQeiojaHjglj7gZhXB5BMho0vb/HErfh50pcmA=";
   };
 
   nativeBuildInputs = [
