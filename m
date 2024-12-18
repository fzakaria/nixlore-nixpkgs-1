From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] nextcloud: remove useless ...
Date: Wed, 18 Dec 2024 18:07:40 +0000
Message-ID: <366241.patch.7b02b2b660b4@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/7b02b2b660b4301cea44d7bf39a7eeddc6a07573
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9634c2818b645c0408189731271c4ad50b0c48fd)
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 1f896fb8eef4..4231f8201da3 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -6,7 +6,6 @@
   python311,
   util-linux,
   ffmpeg,
-  ...
 }:
 stdenv.mkDerivation rec {
   pname = "nextcloud-app-recognise";
