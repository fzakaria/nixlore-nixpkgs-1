From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffon: 2.1.0 -> 2.2.0
Date: Mon, 14 Apr 2025 08:10:39 +0000
Message-ID: <398513.patch.4e784fdfa5ed@nixpkgs.nixlore.dev>
In-Reply-To: <398513@nixpkgs.nixlore.dev>
References: <398513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398513/commits/4e784fdfa5edc26b00fdef1a9f71c5b22c697369
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muffon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/muffon/package.nix b/pkgs/by-name/mu/muffon/package.nix
index 5546b291ec43..70030c4925e8 100644
--- a/pkgs/by-name/mu/muffon/package.nix
+++ b/pkgs/by-name/mu/muffon/package.nix
@@ -7,10 +7,10 @@
 
 let
   pname = "muffon";
-  version = "2.1.0";
+  version = "2.2.0";
   src = fetchurl {
     url = "https://github.com/staniel359/muffon/releases/download/v${version}/muffon-${version}-linux-x86_64.AppImage";
-    hash = "sha256-GT91MLjBWsbk9P5fsIxlYUNziAPsdvMSPq9bLL3rKDw=";
+    hash = "sha256-VzT/jlNmUYFmUUqi8EzE4ilawezqhSgXHz32+S3FMTo=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname src version; };
 in
