From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-runner: 1.6.1 -> 1.7.0
Date: Mon, 03 Feb 2025 11:56:20 +0000
Message-ID: <379081.patch.49528cba9d44@nixpkgs.nixlore.dev>
In-Reply-To: <379081@nixpkgs.nixlore.dev>
References: <379081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379081/commits/49528cba9d4498bb4a1b3092483581363d5864ec
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-runner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-runner/package.nix b/pkgs/by-name/vs/vscode-runner/package.nix
index 24a3a23826f2..8bf7199bdb8e 100644
--- a/pkgs/by-name/vs/vscode-runner/package.nix
+++ b/pkgs/by-name/vs/vscode-runner/package.nix
@@ -7,13 +7,13 @@
 }:
 
 let
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "Merrit";
     repo = "vscode-runner";
     rev = "v${version}";
-    hash = "sha256-mDhwydAFlDcpbpmh+I2zjjuC+/5hmygFkpHSZGEpuLs=";
+    hash = "sha256-e+KwL976Fz2b0IMFhj++xg73MXvyiK5umvvBCyLdXSg=";
   };
 in
 buildDartApplication {
