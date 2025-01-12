From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juce: remove unused argument fetchpatch
Date: Sun, 12 Jan 2025 05:38:41 +0000
Message-ID: <373120.patch.bfac9a0a4390@nixpkgs.nixlore.dev>
In-Reply-To: <373120@nixpkgs.nixlore.dev>
References: <373120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373120/commits/bfac9a0a439077c0963ee4ee89d11f5176a397bd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/misc/juce/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
index 62c11bc4c5b2..fc14aeeb3dc2 100644
--- a/pkgs/development/misc/juce/default.nix
+++ b/pkgs/development/misc/juce/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
 
   # Native build inputs
   cmake,
