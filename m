From: "Nikola Knezevic" <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: 0.3.1 -> 0.3.2
Date: Fri, 23 Aug 2024 12:01:24 +0000
Message-ID: <336756.patch.5b47e5487632@nixpkgs.nixlore.dev>
In-Reply-To: <336756@nixpkgs.nixlore.dev>
References: <336756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336756/commits/5b47e5487632cba163d2ea85c7dff6a11bcacd5a
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/astral-sh/uv/blob/refs/tags/0.3.2/CHANGELOG.md
---
 pkgs/by-name/uv/uv/Cargo.lock  | 4 ++--
 pkgs/by-name/uv/uv/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uv/uv/Cargo.lock b/pkgs/by-name/uv/uv/Cargo.lock
index 1a51a8e083bb..d90529ebcf5e 100644
--- a/pkgs/by-name/uv/uv/Cargo.lock
+++ b/pkgs/by-name/uv/uv/Cargo.lock
@@ -4498,7 +4498,7 @@ checksum = "81dfa00651efa65069b0b6b651f4aaa31ba9e3c3ce0137aaad053604ee7e0314"
 
 [[package]]
 name = "uv"
-version = "0.3.1"
+version = "0.3.2"
 dependencies = [
  "anstream",
  "anyhow",
@@ -5248,7 +5248,7 @@ dependencies = [
 
 [[package]]
 name = "uv-version"
-version = "0.3.1"
+version = "0.3.2"
 
 [[package]]
 name = "uv-virtualenv"
diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 160583c2b8ed..cd16fbc29035 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "uv";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "uv";
     rev = "refs/tags/${version}";
-    hash = "sha256-mBkPoYbixrY+2dHLfkF0xJow5UIl/MNkC0dNc4ZNnlU=";
+    hash = "sha256-BPC60mM/31Xl7qD9pa3CGDwFd7uG3LPAPf/f6tOamc0=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
