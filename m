From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icloudpd: 1.35.0 -> 1.36.1
Date: Sat, 12 Dec 2026 13:55:36 +0000
Message-ID: <601362.patch.54b8d7f9d05d@nixpkgs.nixlore.dev>
In-Reply-To: <601362@nixpkgs.nixlore.dev>
References: <601362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601362/commits/54b8d7f9d05d101c602cab35c161ea8b1734b9e0
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream changelogs:

- https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases#release-v1.36.1
- https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases#release-v1.36.0
---
 pkgs/by-name/ic/icloudpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
index b1cf539bbe89..1495d6e761a5 100644
--- a/pkgs/by-name/ic/icloudpd/package.nix
+++ b/pkgs/by-name/ic/icloudpd/package.nix
@@ -9,14 +9,14 @@
 
 python314Packages.buildPythonApplication (finalAttrs: {
   pname = "icloudpd";
-  version = "1.35.0";
+  version = "1.36.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "icloud-photos-downloader";
     repo = "icloud_photos_downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rhX+8RdiwhnwSUEwXBOiABDv67t44PAIcYhlTVLd8Mw=";
+    hash = "sha256-TFUBjgk+W43AVhvjWhkVdXdtBiVSMGW+nmtPSNrWKbg=";
   };
 
   pythonRelaxDeps = true;
