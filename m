From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Sat, 08 Mar 2025 18:09:11 +0000
Message-ID: <388259.patch.01d5da783acd@nixpkgs.nixlore.dev>
In-Reply-To: <388259@nixpkgs.nixlore.dev>
References: <388259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388259/commits/01d5da783acd3042b1e394dee6226411f79e1d3d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/isobiscuit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/virtualization/isobiscuit/default.nix b/pkgs/tools/virtualization/isobiscuit/default.nix
index 945add7f0da5..6341bef90e8e 100644
--- a/pkgs/tools/virtualization/isobiscuit/default.nix
+++ b/pkgs/tools/virtualization/isobiscuit/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   python3Packages,
+  ...
 }:
 
 buildPythonPackage rec {
