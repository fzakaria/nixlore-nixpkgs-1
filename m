From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/i3/i3-back/package.nix
Date: Fri, 04 Oct 2024 18:01:33 +0000
Message-ID: <346484.patch.26d51f0c3b0d@nixpkgs.nixlore.dev>
In-Reply-To: <346484@nixpkgs.nixlore.dev>
References: <346484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346484/commits/26d51f0c3b0dda1031b5d133ba9eaf5e71057e77
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-back/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-back/package.nix b/pkgs/by-name/i3/i3-back/package.nix
index fac060fe0b44..e21914435f7a 100644
--- a/pkgs/by-name/i3/i3-back/package.nix
+++ b/pkgs/by-name/i3/i3-back/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
   passthru.tests.version = testers.testVersion { package = i3-back; };
 
   meta = {
-    description = "An i3/Sway utility to switch focus to your last focused window.";
+    description = "i3/Sway utility to switch focus to your last focused window";
     homepage = "https://github.com/Cretezy/i3-back";
     changelog = "https://github.com/Cretezy/i3-back/blob/main/CHANGELOG.md";
     license = lib.licenses.mit;
