From: "MSchmoecker" <MSchmoecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pre-commit: add rustup and gcc for nixpkgs-fmt
Date: Fri, 06 Sep 2024 14:55:31 +0000
Message-ID: <340113.patch.a1427d4bfc34@nixpkgs.nixlore.dev>
In-Reply-To: <340113@nixpkgs.nixlore.dev>
References: <340113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340113/commits/a1427d4bfc3472760edaca272b0325e59e1493eb
X-GitHub-Login: MSchmoecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pre-commit/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
index 0afa9180a47d..5ab1d197c890 100644
--- a/pkgs/tools/misc/pre-commit/default.nix
+++ b/pkgs/tools/misc/pre-commit/default.nix
@@ -3,6 +3,8 @@
 , python3Packages
 , libiconv
 , cargo
+, rustup
+, gcc
 , coursier
 , dotnet-sdk
 , git
@@ -43,6 +45,8 @@ buildPythonApplication rec {
     pyyaml
     toml
     virtualenv
+    rustup
+    gcc
   ];
 
   nativeCheckInputs = [
