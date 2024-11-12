From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich-machine-learning: unpin pillow
Date: Tue, 12 Nov 2024 06:05:18 +0000
Message-ID: <355355.patch.1a4ebf1aeb01@nixpkgs.nixlore.dev>
In-Reply-To: <355355@nixpkgs.nixlore.dev>
References: <355355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355355/commits/1a4ebf1aeb0121b7d837905afa556c6f7556bab1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-machine-learning/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 7d29efca5603..f671133e7170 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -25,6 +25,7 @@ python.pkgs.buildPythonApplication rec {
   '';
 
   pythonRelaxDeps = [
+    "pillow"
     "pydantic-settings"
   ];
 
