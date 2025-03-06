From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Thu, 06 Mar 2025 09:52:57 +0000
Message-ID: <387549.patch.848c5f421485@nixpkgs.nixlore.dev>
In-Reply-To: <387549@nixpkgs.nixlore.dev>
References: <387549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387549/commits/848c5f421485859f9b1fb819231fdc89795f2b5d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index c797bf63002e..bded33cbed3a 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "isobiscuit";
-  version = "0.8.1";
+  version = "0.1.81";
 
   src = fetchPypi {
     inherit pname version;
