From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] sydbox: update meta.homepage
Date: Fri, 22 Nov 2024 06:14:07 +0000
Message-ID: <358071.patch.dad024891bd2@nixpkgs.nixlore.dev>
In-Reply-To: <358071@nixpkgs.nixlore.dev>
References: <358071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358071/commits/dad024891bd217506c4fe544933949db73e70578
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7d2908b81b65e7603cbc9ef0f3e11bb89996b3ab)
---
 pkgs/by-name/sy/sydbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 7ed691b22bab..6aa9f47e7699 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -76,7 +76,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = {
     description = "seccomp-based application sandbox";
-    homepage = "https://sydbox.exherbo.org/";
+    homepage = "https://gitlab.exherbo.org/sydbox/sydbox";
     changelog = "https://gitlab.exherbo.org/sydbox/sydbox/-/blob/v${version}/ChangeLog.md";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
