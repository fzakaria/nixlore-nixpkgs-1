From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] golangci-lint: format rfc style
Date: Mon, 11 Nov 2024 07:32:43 +0000
Message-ID: <355143.patch.edb9e947c519@nixpkgs.nixlore.dev>
In-Reply-To: <355143@nixpkgs.nixlore.dev>
References: <355143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355143/commits/edb9e947c519636bb169e39e0a77987cf01f89b3
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/go/golangci-lint/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/golangci-lint/package.nix b/pkgs/by-name/go/golangci-lint/package.nix
index db7219d8c523..62ad9d981019 100644
--- a/pkgs/by-name/go/golangci-lint/package.nix
+++ b/pkgs/by-name/go/golangci-lint/package.nix
@@ -1,4 +1,9 @@
-{ buildGo123Module, fetchFromGitHub, lib, installShellFiles }:
+{
+  buildGo123Module,
+  fetchFromGitHub,
+  lib,
+  installShellFiles,
+}:
 
 buildGo123Module rec {
   pname = "golangci-lint";
@@ -37,6 +42,9 @@ buildGo123Module rec {
     changelog = "https://github.com/golangci/golangci-lint/blob/v${version}/CHANGELOG.md";
     mainProgram = "golangci-lint";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ SuperSandro2000 mic92 ];
+    maintainers = with maintainers; [
+      SuperSandro2000
+      mic92
+    ];
   };
 }
