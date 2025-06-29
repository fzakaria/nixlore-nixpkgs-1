From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol: relax argcomplete
Date: Sun, 29 Jun 2025 15:53:20 +0000
Message-ID: <421037.patch.c2c36f691231@nixpkgs.nixlore.dev>
In-Reply-To: <421037@nixpkgs.nixlore.dev>
References: <421037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421037/commits/c2c36f691231fbc655ba0d9a52cc1d863bbeda57
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index c6fceb771a10..fd0b774384bd 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -18,6 +18,7 @@ python3Packages.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "rich"
+    "argcomplete"
   ];
 
   dependencies =
