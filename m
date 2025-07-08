From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torch-bin: remove unnecessary future dep
Date: Tue, 08 Jul 2025 12:53:14 +0000
Message-ID: <423470.patch.2d5cb4f14963@nixpkgs.nixlore.dev>
In-Reply-To: <423470@nixpkgs.nixlore.dev>
References: <423470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423470/commits/2d5cb4f149637d46d55ef221da2923e3ce847afd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/bin/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
index 1f08d73ec9b8..9ea397293beb 100644
--- a/pkgs/development/python-modules/torch/bin/default.nix
+++ b/pkgs/development/python-modules/torch/bin/default.nix
@@ -17,7 +17,6 @@
 
   # dependencies
   filelock,
-  future,
   jinja2,
   networkx,
   numpy,
@@ -87,7 +86,6 @@ buildPythonPackage {
 
   dependencies = [
     filelock
-    future
     jinja2
     networkx
     numpy
