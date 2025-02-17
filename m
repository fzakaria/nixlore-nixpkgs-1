From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] vscode-extensions.ms-python.mypy-type-checker: 2025.1.10381011 -> 2025.1.10451009
Date: Mon, 17 Feb 2025 09:39:45 +0000
Message-ID: <382787.patch.b98538902bda@nixpkgs.nixlore.dev>
In-Reply-To: <382787@nixpkgs.nixlore.dev>
References: <382787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382787/commits/b98538902bda651cf9340d8d1a4559d8345ef10e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/ms-python.mypy-type-checker/default.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix
index 67f045c70787..6bbd336d3b2f 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix
@@ -5,10 +5,10 @@
 
 vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
-    name = "mypy-type-checker";
     publisher = "ms-python";
-    version = "2025.1.10381011";
-    hash = "sha256-boKUxLOAgQJP13zX/NMhg1MtcrPVQJt5gLbxI7gVSu4=";
+    name = "mypy-type-checker";
+    version = "2025.1.10451009";
+    hash = "sha256-Q6wfbm3FMNe0VB29QOf5ulTelGVmZVHUnmK17vbrqWc=";
   };
 
   meta = {
