From: "Nikola Knezevic" <nikola.knezevic@imc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] uv: 0.3.0 -> 0.3.1
Date: Thu, 22 Aug 2024 10:51:48 +0000
Message-ID: <336519.patch.f0e4740eed69@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/f0e4740eed69c7c12be4001f749ea2ed6f3c062d
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/astral-sh/uv/blob/refs/tags/0.3.1/CHANGELOG.md
---
 pkgs/by-name/uv/uv/Cargo.lock  | 4 ++--
 pkgs/by-name/uv/uv/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uv/uv/Cargo.lock b/pkgs/by-name/uv/uv/Cargo.lock
index 8f6662462218..1a51a8e083bb 100644
--- a/pkgs/by-name/uv/uv/Cargo.lock
+++ b/pkgs/by-name/uv/uv/Cargo.lock
@@ -4498,7 +4498,7 @@ checksum = "81dfa00651efa65069b0b6b651f4aaa31ba9e3c3ce0137aaad053604ee7e0314"
 
 [[package]]
 name = "uv"
-version = "0.3.0"
+version = "0.3.1"
 dependencies = [
  "anstream",
  "anyhow",
@@ -5248,7 +5248,7 @@ dependencies = [
 
 [[package]]
 name = "uv-version"
-version = "0.3.0"
+version = "0.3.1"
 
 [[package]]
 name = "uv-virtualenv"
diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 62b1b590a4ae..160583c2b8ed 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "uv";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "uv";
     rev = "refs/tags/${version}";
-    hash = "sha256-5tX7PvON/n2ntwunoKU/U9zUIVxU+SPVWXelfHapqDA=";
+    hash = "sha256-mBkPoYbixrY+2dHLfkF0xJow5UIl/MNkC0dNc4ZNnlU=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
