From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snapcraft: relax `click` version dependency
Date: Tue, 11 Mar 2025 23:07:55 +0000
Message-ID: <389113.patch.5270a7d909db@nixpkgs.nixlore.dev>
In-Reply-To: <389113@nixpkgs.nixlore.dev>
References: <389113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389113/commits/5270a7d909dbfd67d1ddbdd87676da361ad0fa40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapcraft/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
index c1ab81655583..8c64b299bc55 100644
--- a/pkgs/by-name/sn/snapcraft/package.nix
+++ b/pkgs/by-name/sn/snapcraft/package.nix
@@ -104,6 +104,7 @@ python3Packages.buildPythonApplication rec {
   build-system = with python3Packages; [ setuptools-scm ];
 
   pythonRelaxDeps = [
+    "click"
     "craft-parts"
     "cryptography"
     "docutils"
