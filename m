From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] google-chrome: add changelog link to make it easier for reviewers Look for Chrome Desktop Stable update in the posts to see the changelog
Date: Sun, 28 Jul 2024 20:19:58 +0000
Message-ID: <330727.patch.28d3585633bf@nixpkgs.nixlore.dev>
In-Reply-To: <330727@nixpkgs.nixlore.dev>
References: <330727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330727/commits/28d3585633bf38f9c02e5380d6a22dc6e46a5aba
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 117a1c494c62d4f0ab486b136c3b7bb598e20490)
---
 pkgs/by-name/go/google-chrome/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index b1e207834c93..e314cfdab3b6 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -157,6 +157,7 @@ in stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "A freeware web browser developed by Google";
     homepage = "https://www.google.com/chrome/browser/";
+    changelog = "https://chromereleases.googleblog.com/";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ jnsgruk johnrtitor ];
