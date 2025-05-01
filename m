From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yt-dlp: 2025.3.27 -> 2025.3.31
Date: Thu, 01 May 2025 21:47:03 +0000
Message-ID: <403465.patch.cd7cff236077@nixpkgs.nixlore.dev>
In-Reply-To: <403465@nixpkgs.nixlore.dev>
References: <403465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403465/commits/cd7cff2360770e96cedc6b5b02bd7070156c8a40
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yt-dlp/yt-dlp/releases/tag/2025.03.31
Diff: https://github.com/yt-dlp/yt-dlp/compare/2025.03.27...2025.03.31
(cherry picked from commit 4b8d970047a705a59b735fdedc8cad38a089fd0b)
---
 pkgs/by-name/yt/yt-dlp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index 59b89a61cff1..00619fdb303c 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -17,13 +17,13 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2025.3.27";
+  version = "2025.3.31";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "yt_dlp";
-    hash = "sha256-MMsHj4A7U5sqZlIcXshtMowH90rsqUQAaeWGGcKZzxU=";
+    hash = "sha256-G/4OZg0acKCeJ7LVj5LjCx4uNizEh4KfL4JDRq5J+5E=";
   };
 
   build-system = with python3Packages; [
