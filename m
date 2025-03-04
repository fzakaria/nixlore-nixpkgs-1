From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] wayvnc: 0.8.0 -> 0.9.0
Date: Tue, 04 Mar 2025 06:10:06 +0000
Message-ID: <386915.patch.300f6a8f629f@nixpkgs.nixlore.dev>
In-Reply-To: <386915@nixpkgs.nixlore.dev>
References: <386915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386915/commits/300f6a8f629f5de4fdc293e039791b503ec79063
X-GitHub-Login: blue7wings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/any1/wayvnc/compare/v0.8.0...v0.9.0

Changelog: https://github.com/any1/wayvnc/releases/tag/v0.9.0
(cherry picked from commit 3ee3a77c022b780d1f34d9d81eca775d06f73ca7)
---
 pkgs/by-name/wa/wayvnc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wayvnc/package.nix b/pkgs/by-name/wa/wayvnc/package.nix
index 53f993760fc1..6798a75678fa 100644
--- a/pkgs/by-name/wa/wayvnc/package.nix
+++ b/pkgs/by-name/wa/wayvnc/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "wayvnc";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-IGEM212CU91+pT8xq3BzrPrIDUZxZveb2jhatMGJAsw=";
+    hash = "sha256-yZHS8n4eMbWBFM3Y92aLxJpP8CEUk6r8MKLY9yBg7a4=";
   };
 
   strictDeps = true;
