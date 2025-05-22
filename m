From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] makeBinaryWrapper: cc no longer an alias
Date: Thu, 22 May 2025 18:40:03 +0000
Message-ID: <409851.patch.7ef44959c7da@nixpkgs.nixlore.dev>
In-Reply-To: <409851@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851/commits/7ef44959c7da11fc09be0b3f67fdfd2be8474c09
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makeBinaryWrapper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/makeBinaryWrapper/package.nix b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
index 749851d547e2..50f649d9cb71 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/package.nix
+++ b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
@@ -5,7 +5,7 @@
   dieHook,
   writeShellScript,
   tests,
-  cc ? targetPackages.stdenv.cc,
+  cc,
   sanitizers ? [ ],
 }:
 
