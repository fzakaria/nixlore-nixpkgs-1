From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spyder: relax python-lsp-server dep
Date: Tue, 08 Jul 2025 20:20:50 +0000
Message-ID: <423602.patch.1ff3a9960f3b@nixpkgs.nixlore.dev>
In-Reply-To: <423602@nixpkgs.nixlore.dev>
References: <423602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423602/commits/1ff3a9960f3bf3787bfa87cf4bca25e52cbb0a0a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spyder/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index 057a3e17600e..79d7adddd1bd 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -74,6 +74,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "ipython"
+    "python-lsp-server"
   ];
 
   dependencies = [
