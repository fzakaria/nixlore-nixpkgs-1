From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tbb: add silvanshade to maintainers
Date: Wed, 14 May 2025 01:16:44 +0000
Message-ID: <406905.patch.a797aa1d897f@nixpkgs.nixlore.dev>
In-Reply-To: <406905@nixpkgs.nixlore.dev>
References: <406905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406905/commits/a797aa1d897f8b3ee8dd5bbaf2403b75047f7de6
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a00b4ecf4e8e2635f95882ee968b6290d7e8b7e)
---
 pkgs/development/libraries/tbb/2020_3.nix  | 1 +
 pkgs/development/libraries/tbb/2022_0.nix  | 1 +
 pkgs/development/libraries/tbb/default.nix | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/tbb/2020_3.nix b/pkgs/development/libraries/tbb/2020_3.nix
index 0399aa4c165f..82101272c395 100644
--- a/pkgs/development/libraries/tbb/2020_3.nix
+++ b/pkgs/development/libraries/tbb/2020_3.nix
@@ -124,6 +124,7 @@ stdenv.mkDerivation rec {
     '';
     platforms = platforms.unix;
     maintainers = with maintainers; [
+      silvanshade
       thoughtpolice
       tmarkus
     ];
diff --git a/pkgs/development/libraries/tbb/2022_0.nix b/pkgs/development/libraries/tbb/2022_0.nix
index 75348dfa3323..bf7522d5c34d 100644
--- a/pkgs/development/libraries/tbb/2022_0.nix
+++ b/pkgs/development/libraries/tbb/2022_0.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation rec {
     '';
     platforms = platforms.unix ++ platforms.windows;
     maintainers = with maintainers; [
+      silvanshade
       thoughtpolice
       tmarkus
     ];
diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
index 5e3b35293e9c..31131431aec0 100644
--- a/pkgs/development/libraries/tbb/default.nix
+++ b/pkgs/development/libraries/tbb/default.nix
@@ -98,6 +98,7 @@ stdenv.mkDerivation rec {
     '';
     platforms = platforms.unix ++ platforms.windows;
     maintainers = with maintainers; [
+      silvanshade
       thoughtpolice
       tmarkus
     ];
