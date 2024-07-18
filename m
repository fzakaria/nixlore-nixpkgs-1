From: "Dominic Shelton" <frogamic@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nitrokey-app2: Relax dependencies
Date: Thu, 18 Jul 2024 15:02:08 +0000
Message-ID: <328197.patch.ba4f74c51ab5@nixpkgs.nixlore.dev>
In-Reply-To: <328197@nixpkgs.nixlore.dev>
References: <328197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328197/commits/ba4f74c51ab515475770b4948318dc668c113e15
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nitrokey-app2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
index 5477a603d4af..791bf7cf30a8 100644
--- a/pkgs/tools/security/nitrokey-app2/default.nix
+++ b/pkgs/tools/security/nitrokey-app2/default.nix
@@ -37,6 +37,8 @@ python3.pkgs.buildPythonApplication rec {
     qt-material
   ];
 
+  pythonRelaxDeps = [ "pynitrokey" ];
+
   pythonImportsCheck = [
     "nitrokeyapp"
   ];
