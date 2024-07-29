From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] shell.nix: Set name
Date: Mon, 29 Jul 2024 08:32:59 +0000
Message-ID: <330822.patch.3bc9864e0425@nixpkgs.nixlore.dev>
In-Reply-To: <330822@nixpkgs.nixlore.dev>
References: <330822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330822/commits/3bc9864e0425354742ae53e718743bee006d8b0c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 shell.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/shell.nix b/shell.nix
index 6de2ff12daac..265d45085aeb 100644
--- a/shell.nix
+++ b/shell.nix
@@ -28,6 +28,7 @@ let
 in
 curPkgs
 // pkgs.mkShellNoCC {
+  name = "nixpkgs";
   inputsFrom = [
     fmt.shell
   ];
