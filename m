From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] fixup! python3Packages.pytestCheckXfailHook: init
Date: Sun, 29 Oct 2023 14:22:00 +0000
Message-ID: <264175.patch.c0bab44dc1e7@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175/commits/c0bab44dc1e70c857c55d3fcb969a08869057215
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 01e4a1318e60..9948d7b73197 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11191,7 +11191,7 @@ self: super: with self; {
 
   pytest-mypy-plugins = callPackage ../development/python-modules/pytest-mypy-plugins { };
 
-  pytest-nixpkgs-network-xfail = callPackage ../development/python-modules/pytest-nixpkgs-network-xfail { };
+  pytest-nixpkgs-xfail-hook = callPackage ../development/python-modules/pytest-nixpkgs-xfail-hook { };
 
   pytest-openfiles = callPackage ../development/python-modules/pytest-openfiles { };
 
