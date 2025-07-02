From: "Victor Duarte" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] claude-usage-monitor: init at 1.0.19-unstable-2024-06-30
Date: Wed, 02 Jul 2025 15:15:06 +0000
Message-ID: <421816.patch.92b436763c69@nixpkgs.nixlore.dev>
In-Reply-To: <421816@nixpkgs.nixlore.dev>
References: <421816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421816/commits/92b436763c6976fc400d2859a0e8f9bbcb6c67f2
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Real-time terminal monitoring tool for Claude AI token usage.
Reads local usage data files for privacy-preserving monitoring.
---
 pkgs/by-name/cl/claude-usage-monitor/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/claude-usage-monitor/package.nix b/pkgs/by-name/cl/claude-usage-monitor/package.nix
index c1f6ae917e9b..8d3f1b10b2a2 100644
--- a/pkgs/by-name/cl/claude-usage-monitor/package.nix
+++ b/pkgs/by-name/cl/claude-usage-monitor/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, python3Packages
-, fetchFromGitHub
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -51,4 +52,4 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "claude-monitor";
     platforms = platforms.unix;
   };
-}
\ No newline at end of file
+}
