From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python312Packages.torch: add GaetanLepage as maintainer
Date: Tue, 17 Jun 2025 11:54:27 +0000
Message-ID: <417514.patch.44c99c4f6097@nixpkgs.nixlore.dev>
In-Reply-To: <417514@nixpkgs.nixlore.dev>
References: <417514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417514/commits/44c99c4f6097589ffae01095d69046f92fc635c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f583edf99684fb504e7fd950a0f23869c312c56)
---
 pkgs/development/python-modules/torch/source/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 1eb197bdcdcc..3c9574ff87a4 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -732,6 +732,7 @@ buildPythonPackage rec {
     homepage = "https://pytorch.org/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
+      GaetanLepage
       teh
       thoughtpolice
       tscholak
