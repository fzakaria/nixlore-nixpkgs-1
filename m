From: "Charlie Batten" <charlie.batten@microlise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] prusa-slicer: add fetchurl for dep
Date: Tue, 19 Nov 2024 16:49:44 +0000
Message-ID: <357331.patch.0a9bfe965317@nixpkgs.nixlore.dev>
In-Reply-To: <357331@nixpkgs.nixlore.dev>
References: <357331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357331/commits/0a9bfe96531791da14fb864cf435ecc354d7c807
X-GitHub-Login: cbat98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 8ae6632910de..cde616f41380 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -3,6 +3,7 @@
 , binutils
 , fetchFromGitHub
 , fetchpatch
+, fetchurl
 , cmake
 , pkg-config
 , wrapGAppsHook3
