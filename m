From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ton: 2024.09 -> 2024.10
Date: Fri, 15 Nov 2024 18:11:45 +0000
Message-ID: <356241.patch.8cec28b9b823@nixpkgs.nixlore.dev>
In-Reply-To: <356241@nixpkgs.nixlore.dev>
References: <356241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356241/commits/8cec28b9b8239c6d8793b8759a155efce7e421d4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ton-blockchain/ton/compare/v2024.09...v2024.10

Changelog: https://github.com/ton-blockchain/ton/blob/v2024.10/Changelog.md
(cherry picked from commit f8cef63347c754b56b5de3bc72d190b3d178aef0)
---
 pkgs/by-name/to/ton/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/ton/package.nix b/pkgs/by-name/to/ton/package.nix
index c4014a012723..f929c0b618b0 100644
--- a/pkgs/by-name/to/ton/package.nix
+++ b/pkgs/by-name/to/ton/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ton";
-  version = "2024.09";
+  version = "2024.10";
 
   src = fetchFromGitHub {
     owner = "ton-blockchain";
     repo = "ton";
     rev = "v${version}";
-    hash = "sha256-IzDftvPwsKWEVn4R8QL6j1ceA26BksKSrlr0CkFZlrU=";
+    hash = "sha256-Eab5tXP5gv9v/hu/Eh2WC/SeJ/bG1u6FKbREKB/ry9c=";
     fetchSubmodules = true;
   };
 
