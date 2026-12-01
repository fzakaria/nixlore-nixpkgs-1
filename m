From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] equicord: 2026-11-21 -> 2026-12-05
Date: Tue, 01 Dec 2026 14:18:18 +0000
Message-ID: <596124.patch.74fd4273dccb@nixpkgs.nixlore.dev>
In-Reply-To: <596124@nixpkgs.nixlore.dev>
References: <596124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596124/commits/74fd4273dccbc71aeb573063d44c8e3a295cb818
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eq/equicord/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
index b4064446f04e..74a4f711a8d8 100644
--- a/pkgs/by-name/eq/equicord/package.nix
+++ b/pkgs/by-name/eq/equicord/package.nix
@@ -20,13 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
   # the Equicord repository. Dates as tags (and automatic releases) were the compromise
   # we came to with upstream. Please do not change the version schema (e.g., to semver)
   # unless upstream changes the tag schema from dates.
-  version = "2026-11-21";
+  version = "2026-12-05";
 
   src = fetchFromGitHub {
     owner = "Equicord";
     repo = "Equicord";
     tag = finalAttrs.version;
-    hash = "sha256-LD0DdtnKFd8ir1CsASH8ghWaDQot9o18FVUOiuDD7IQ=";
+    hash = "sha256-fxuS3yePPSBgyv/rgQ1k2DVN4egiCoaYPBrnH7/U4eQ=";
   };
 
   pnpmDeps = fetchPnpmDeps {
