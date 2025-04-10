From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nufmt: 0-unstable-2024-11-21 -> 0-unstable-2025-04-09
Date: Thu, 10 Apr 2025 04:09:33 +0000
Message-ID: <397579.patch.68e8ca867723@nixpkgs.nixlore.dev>
In-Reply-To: <397579@nixpkgs.nixlore.dev>
References: <397579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397579/commits/68e8ca867723df74a8a99488975fa03508badc13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
index 5c5ccfecb46d..33cafd689865 100644
--- a/pkgs/by-name/nu/nufmt/package.nix
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "nufmt";
-  version = "0-unstable-2024-11-21";
+  version = "0-unstable-2025-04-09";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nufmt";
-    rev = "628a3b73ea637c96f2c191ae066cf1cecadeafa3";
-    hash = "sha256-ideILLOawU6BNawmr4lqt2LGkf29wvlwQe9gqgdYRiI=";
+    rev = "8a29b3a1e3b8009c0c2430d5158ac3ddb7f9e023";
+    hash = "sha256-aUaM/haZZOagG8/e4eUFsZJ1bhwAaS7fwNoCFUFYEAg=";
   };
 
   nativeBuildInputs = [
