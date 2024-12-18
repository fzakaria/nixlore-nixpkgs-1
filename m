From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] nextcloudXXPackages.apps.recognize: add meta.description
Date: Wed, 18 Dec 2024 18:07:52 +0000
Message-ID: <366241.patch.d21375d56159@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/d21375d561596e0ccd230969ff5627a09d93b175
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and meta.changelog

(cherry picked from commit 4bdb74811ea2b24688e5995e004c47444a905d0b)
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 86d648447959..2e0a45ca4dd2 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -135,5 +135,7 @@ stdenv.mkDerivation rec {
       This app goes through your media collection and adds fitting tags, automatically categorizing your photos and music.
     '';
     homepage = "https://apps.nextcloud.com/apps/recognize";
+    description = "Smart media tagging for Nextcloud: recognizes faces, objects, landscapes, music genres";
+    changelog = "https://github.com/nextcloud/recognize/blob/v${version}/CHANGELOG.md";
   };
 }
