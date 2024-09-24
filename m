From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zed-editor: change pname to zed-editor
Date: Tue, 24 Sep 2024 11:21:02 +0000
Message-ID: <344193.patch.b2b5981284c4@nixpkgs.nixlore.dev>
In-Reply-To: <344193@nixpkgs.nixlore.dev>
References: <344193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344193/commits/b2b5981284c418b757d79a04ad4bf172fe4d1d2a
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are like three different packages with zed
---
 pkgs/by-name/ze/zed-editor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index cdc08c9ce90c..ab630cd1edc7 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -84,7 +84,7 @@ let
     };
 in
 rustPlatform.buildRustPackage rec {
-  pname = "zed";
+  pname = "zed-editor";
   version = "0.153.6";
 
   src = fetchFromGitHub {
