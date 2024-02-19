From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: 0.1.4 -> 0.1.5
Date: Mon, 19 Feb 2024 13:06:39 +0000
Message-ID: <289959.patch.9b0e483241c1@nixpkgs.nixlore.dev>
In-Reply-To: <289959@nixpkgs.nixlore.dev>
References: <289959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289959/commits/9b0e483241c1e53e288c22f4c70ac27b590550ec
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astral-sh/uv/compare/0.1.4...0.1.5
---
 pkgs/by-name/uv/uv/Cargo.lock  | 3 ++-
 pkgs/by-name/uv/uv/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uv/uv/Cargo.lock b/pkgs/by-name/uv/uv/Cargo.lock
index 5466f637ef71..e6331640f250 100644
--- a/pkgs/by-name/uv/uv/Cargo.lock
+++ b/pkgs/by-name/uv/uv/Cargo.lock
@@ -1237,6 +1237,7 @@ name = "gourgeist"
 version = "0.0.4"
 dependencies = [
  "anstream",
+ "cachedir",
  "camino",
  "clap",
  "directories",
@@ -4115,7 +4116,7 @@ checksum = "f00cc9702ca12d3c81455259621e676d0f7251cec66a21e98fe2e9a37db93b2a"
 
 [[package]]
 name = "uv"
-version = "0.1.4"
+version = "0.1.5"
 dependencies = [
  "anstream",
  "anyhow",
diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index aa05d6517d91..52d3bdb3465a 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -15,14 +15,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "uv";
-  version = "0.1.4";
+  version = "0.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "uv";
     rev = version;
-    hash = "sha256-0bG1nReTaNqjHXCeW8gg3AWfXpsm8KulX6jsZQMVLlg=";
+    hash = "sha256-aiTec1uWcLcCA03qki5EE7Yy4Ne2+kXu9YtIVIAyd+o=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
