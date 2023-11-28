From: "penalty1083" <penalty1083@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geph: add cacert to provide certificates during fetches
Date: Tue, 28 Nov 2023 12:35:34 +0000
Message-ID: <270630.patch.d09245f1b9e5@nixpkgs.nixlore.dev>
In-Reply-To: <270630@nixpkgs.nixlore.dev>
References: <270630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270630/commits/d09245f1b9e55bf3e4d7ca31a6f4738393669657
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 950887fc2ab298cc1f65e0bafe4285fdcd74c8a9)
---
 pkgs/applications/networking/geph/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
index 4ebbc3370e4d..1b839d748477 100644
--- a/pkgs/applications/networking/geph/default.nix
+++ b/pkgs/applications/networking/geph/default.nix
@@ -5,6 +5,7 @@
 , buildGoModule
 , makeWrapper
 , nodePackages
+, cacert
 , esbuild
 , jq
 , moreutils
@@ -69,6 +70,7 @@ in
         jq
         moreutils
         nodePackages.pnpm
+        cacert
       ];
 
       installPhase = ''
