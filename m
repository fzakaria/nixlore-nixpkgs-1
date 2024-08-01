From: "Nishimara" <admin@abdulakh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zapret: 0-unstable-2024-07-16 -> 0-unstable-2024-08-01
Date: Thu, 01 Aug 2024 12:54:59 +0000
Message-ID: <331523.patch.798d1d109b6f@nixpkgs.nixlore.dev>
In-Reply-To: <331523@nixpkgs.nixlore.dev>
References: <331523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331523/commits/798d1d109b6fca313327d4f0d27013a66b18f7d4
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
index ef272bc67f24..a3b32c82c5c3 100644
--- a/pkgs/by-name/za/zapret/package.nix
+++ b/pkgs/by-name/za/zapret/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation {
   pname = "zapret";
-  version = "0-unstable-2024-07-16";
+  version = "0-unstable-2024-08-01";
 
   src = fetchFromGitHub {
     owner = "bol-van";
     repo = "zapret";
-    rev = "9fcd8f830ebde2491719a5c698e22d1d5210e0fb";
+    rev = "9cf72b7c68f6a7c80dfddc6c1cf6d6db32718376";
     sha256 = "sha256-8cqKCNYLLkZXlwrybKUPG6fLd7gmf8zV9tjWoTxAwIY=";
   };
 
