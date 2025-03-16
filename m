From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-chain: 0-unstable-2024-11-16 -> 0-unstable-2025-03-10
Date: Sun, 16 Mar 2025 15:17:56 +0000
Message-ID: <390410.patch.e900ca78a3da@nixpkgs.nixlore.dev>
In-Reply-To: <390410@nixpkgs.nixlore.dev>
References: <390410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390410/commits/e900ca78a3da4a0fd8a4c380ba18336dd47354c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-chain/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
index 9514b00610f9..75988de070d8 100644
--- a/pkgs/by-name/gi/git-chain/package.nix
+++ b/pkgs/by-name/gi/git-chain/package.nix
@@ -12,13 +12,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "git-chain";
-  version = "0-unstable-2024-11-16";
+  version = "0-unstable-2025-03-10";
 
   src = fetchFromGitHub {
     owner = "dashed";
     repo = "git-chain";
-    rev = "90165393a9e78b1e0837b8ad0c6acd8b1253731a";
-    hash = "sha256-hRBymc4wmmniD4IwmgxSw1EIkT6omoqdrnwr+Eaa/yg=";
+    rev = "d06b022b7bccf612fc5651c7ae119b37f69ac4ca";
+    hash = "sha256-lfiwRJSzOlWdj9BfPfb/Vnd2NtzyK7HAHhERKFYOjM8=";
   };
 
   useFetchCargoVendor = true;
