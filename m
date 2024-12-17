From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] tone: format
Date: Tue, 17 Dec 2024 18:25:12 +0000
Message-ID: <365959.patch.512f7c377625@nixpkgs.nixlore.dev>
In-Reply-To: <365959@nixpkgs.nixlore.dev>
References: <365959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365959/commits/512f7c377625efa8c059d78c535a63009dd973f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4700e0ac5781db1f45b35af5334f1e98457014b4)
---
 pkgs/by-name/to/tone/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
index c6dc5daa0423..e7ae1c740f29 100644
--- a/pkgs/by-name/to/tone/package.nix
+++ b/pkgs/by-name/to/tone/package.nix
@@ -1,4 +1,10 @@
-{ lib, fetchFromGitHub, buildDotnetModule, ffmpeg-full, dotnetCorePackages }:
+{
+  lib,
+  fetchFromGitHub,
+  buildDotnetModule,
+  ffmpeg-full,
+  dotnetCorePackages,
+}:
 
 buildDotnetModule rec {
   pname = "tone";
