From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wayvnc: 0.9.0 -> 0.9.1
Date: Tue, 19 Nov 2024 14:30:04 +0000
Message-ID: <357285.patch.9f47ffcf36c0@nixpkgs.nixlore.dev>
In-Reply-To: <357285@nixpkgs.nixlore.dev>
References: <357285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357285/commits/9f47ffcf36c0367036dd1b3fcdb12d2886fff38d
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/any1/wayvnc/compare/v0.9.0...v0.9.1

Changelog: https://github.com/any1/wayvnc/releases/tag/v0.9.1
---
 pkgs/by-name/wa/wayvnc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wayvnc/package.nix b/pkgs/by-name/wa/wayvnc/package.nix
index 6798a75678fa..0da4469f0ed9 100644
--- a/pkgs/by-name/wa/wayvnc/package.nix
+++ b/pkgs/by-name/wa/wayvnc/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "wayvnc";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-yZHS8n4eMbWBFM3Y92aLxJpP8CEUk6r8MKLY9yBg7a4=";
+    hash = "sha256-LINzkC18gitj1a8Giqlt/6LyydOdV+8YXRJmuxT/Nq8=";
   };
 
   strictDeps = true;
