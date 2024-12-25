From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] koboldcpp: remove `gitUpdater`
Date: Wed, 25 Dec 2024 14:56:26 +0000
Message-ID: <368139.patch.b4406428f674@nixpkgs.nixlore.dev>
In-Reply-To: <368139@nixpkgs.nixlore.dev>
References: <368139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368139/commits/b4406428f6743810ba7ed9837a614aa64c0d2085
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4bd5e1da37c506ac21862d28064977103fb805df)
---
 pkgs/by-name/ko/koboldcpp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 457733e63633..4ad4ad01a82d 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   stdenv,
   makeWrapper,
-  gitUpdater,
   python3Packages,
   tk,
   addDriverRunpath,
