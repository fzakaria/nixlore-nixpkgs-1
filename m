From: "penalty1083" <penalty1083@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geph: add cacert to provide certificates during fetches
Date: Wed, 22 Nov 2023 02:15:43 +0000
Message-ID: <269099.patch.950887fc2ab2@nixpkgs.nixlore.dev>
In-Reply-To: <269099@nixpkgs.nixlore.dev>
References: <269099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269099/commits/950887fc2ab298cc1f65e0bafe4285fdcd74c8a9
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
