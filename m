From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restic-integrity: 1.3.1 -> 1.4.0
Date: Fri, 03 Jan 2025 16:58:28 +0000
Message-ID: <370667.patch.f5d338a6f4a2@nixpkgs.nixlore.dev>
In-Reply-To: <370667@nixpkgs.nixlore.dev>
References: <370667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370667/commits/f5d338a6f4a20c8db4f7854e05424d30d030e6a1
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restic-integrity/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/restic-integrity/package.nix b/pkgs/by-name/re/restic-integrity/package.nix
index a46510bb4dec..0d4be3d8410c 100644
--- a/pkgs/by-name/re/restic-integrity/package.nix
+++ b/pkgs/by-name/re/restic-integrity/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "restic-integrity";
-  version = "1.3.1";
+  version = "1.4.0";
 
   src = fetchFromGitea {
     domain = "git.nwex.de";
     owner = "networkException";
     repo = "restic-integrity";
-    rev = version;
-    hash = "sha256-5F2nFSyqrT4JEzUb1NVk0g2LqgwRix3rfflXJ3pttvo=";
+    tag = version;
+    hash = "sha256-Nii+rdz51+Acd+lZVpBispeFfVE8buxEGHvK2zMKbOM=";
   };
 
-  cargoHash = "sha256-97M7dqgTzl2ysegavwzf6xtYKum/s9cq4vgaIQR7IA0=";
+  cargoHash = "sha256-ua2YQdevf1MalqeNvAAgtlESwN5gA+N3FCQUiKd0wMM=";
 
   meta = with lib; {
     description = "CLI tool to check the integrity of a restic repository without unlocking it";
