From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests: enable llvmPackages_git
Date: Wed, 24 Jul 2024 04:03:26 +0000
Message-ID: <329570.patch.9128fc67fa51@nixpkgs.nixlore.dev>
In-Reply-To: <329570@nixpkgs.nixlore.dev>
References: <329570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329570/commits/9128fc67fa519382f29e0cc7bd2531fd12d0ed2e
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 1b7882bcbed3..3612bbfd1ef8 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -12,7 +12,6 @@ with pkgs;
         # Are throw aliases.
         (filter (n: n != "llvmPackages_rocm"))
         (filter (n: n != "llvmPackages_latest"))
-        (filter (n: n != "llvmPackages_git"))
         (filter (n: n != "llvmPackages_6"))
         (filter (n: n != "llvmPackages_7"))
         (filter (n: n != "llvmPackages_8"))
