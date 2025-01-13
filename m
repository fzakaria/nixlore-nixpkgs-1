From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] p3x-onenote: add ryand56 as maintainer
Date: Mon, 13 Jan 2025 17:26:15 +0000
Message-ID: <373505.patch.223c5e6cbad3@nixpkgs.nixlore.dev>
In-Reply-To: <373505@nixpkgs.nixlore.dev>
References: <373505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373505/commits/223c5e6cbad3288fa964f0bd296b9a4cd46cf107
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p3/p3x-onenote/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/p3/p3x-onenote/package.nix b/pkgs/by-name/p3/p3x-onenote/package.nix
index 8ff6ad8cf532..4958d02b358a 100644
--- a/pkgs/by-name/p3/p3x-onenote/package.nix
+++ b/pkgs/by-name/p3/p3x-onenote/package.nix
@@ -54,7 +54,10 @@ appimageTools.wrapType2 rec {
     homepage = "https://github.com/patrikx3/onenote";
     description = "Linux Electron Onenote - A Linux compatible version of OneNote";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tiagolobocastro ];
+    maintainers = with lib.maintainers; [
+      tiagolobocastro
+      ryand56
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
