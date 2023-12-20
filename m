From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/bambu-studio/orca-slicer.nix
Date: Wed, 20 Dec 2023 12:59:35 +0000
Message-ID: <275638.patch.c52e817405b2@nixpkgs.nixlore.dev>
In-Reply-To: <275638@nixpkgs.nixlore.dev>
References: <275638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275638/commits/c52e817405b223e09f7390af7d0dd4a6f0d9f727
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/bambu-studio/orca-slicer.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/bambu-studio/orca-slicer.nix b/pkgs/applications/misc/bambu-studio/orca-slicer.nix
index e6e48f4af4f6..17896cf5fa20 100644
--- a/pkgs/applications/misc/bambu-studio/orca-slicer.nix
+++ b/pkgs/applications/misc/bambu-studio/orca-slicer.nix
@@ -1,9 +1,6 @@
 { lib, fetchFromGitHub, makeDesktopItem, bambu-studio }:
 let
-
-
-  orca-slicer = bambu-studio.overrideAttrs (finalAttrs: previousAttrs: rec {
-
+  orca-slicer = bambu-studio.overrideAttrs (finalAttrs: previousAttrs: {
     version = "1.8.1";
     pname = "orca-slicer";
 
