From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.shiboken6: use `qt6.darwinVersionInputs`
Date: Fri, 08 Nov 2024 21:24:36 +0000
Message-ID: <354599.patch.88895fc2bf8c@nixpkgs.nixlore.dev>
In-Reply-To: <354599@nixpkgs.nixlore.dev>
References: <354599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354599/commits/88895fc2bf8c086a46b734aeb72ab9cc3872b541
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiboken6/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
index 911f68900789..e5889977ed13 100644
--- a/pkgs/development/python-modules/shiboken6/default.nix
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -35,6 +35,7 @@ stdenv'.mkDerivation (finalAttrs: {
     llvmPackages.llvm
     llvmPackages.libclang
     python.pkgs.qt6.qtbase
+    python.pkgs.qt6.darwinVersionInputs
     python.pkgs.ninja
     python.pkgs.packaging
     python.pkgs.setuptools
