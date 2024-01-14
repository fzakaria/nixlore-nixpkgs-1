From: "Tulili" <tulilirockz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pkgs.writers: fix type in description for writeHaskellBin
Date: Sun, 14 Jan 2024 23:32:18 +0000
Message-ID: <281039.patch.1e7dc0e1b83e@nixpkgs.nixlore.dev>
In-Reply-To: <281039@nixpkgs.nixlore.dev>
References: <281039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281039/commits/1e7dc0e1b83e50a5ad8e108d417cf59ac6e9d501
X-GitHub-Login: tulilirockz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 030cb55eb6f2..8a23e5dd4a66 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -181,7 +181,7 @@ rec {
       inherit strip;
     } name;
 
-  # writeHaskellBin takes the same arguments as kell but outputs a directory (like writeScriptBin)
+  # writeHaskellBin takes the same arguments as writeHaskell but outputs a directory (like writeScriptBin)
   writeHaskellBin = name:
     writeHaskell "/bin/${name}";
 
