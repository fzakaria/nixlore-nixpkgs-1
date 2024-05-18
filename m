From: "Maksim" <namespaceblueberry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update default.nix
Date: Sat, 18 May 2024 14:49:21 +0000
Message-ID: <312684.patch.75a33c658743@nixpkgs.nixlore.dev>
In-Reply-To: <312684@nixpkgs.nixlore.dev>
References: <312684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312684/commits/75a33c65874326a3a8c0f386f9cbd61c4705a6d1
X-GitHub-Login: MyGitHubBlueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove trailing white spaces
---
 pkgs/development/python-modules/pywal16/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pywal16/default.nix b/pkgs/development/python-modules/pywal16/default.nix
index 875230025a12..54c2fd1db9f3 100644
--- a/pkgs/development/python-modules/pywal16/default.nix
+++ b/pkgs/development/python-modules/pywal16/default.nix
@@ -3,11 +3,11 @@
 # Please, feel free to maintain this (I don't know what I'm doing)
 
 
-{ lib, 
+{ lib,
   python3,
-  fetchPypi, 
-  imagemagick, 
-  feh, 
+  fetchPypi,
+  imagemagick,
+  feh,
   ...
 }:
 
