From: "Thomas Singer" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] smartgit: fix changelog link
Date: Tue, 15 Apr 2025 08:35:30 +0000
Message-ID: <398798.patch.dc3f12e40d9b@nixpkgs.nixlore.dev>
In-Reply-To: <398798@nixpkgs.nixlore.dev>
References: <398798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398798/commits/dc3f12e40d9b2ef4b373efefc5bff8b74103747f
X-GitHub-Login: tmssngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index c3c907ffc683..6d979ecc6c83 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
       Command line Git is required.
     '';
     homepage = "https://www.syntevo.com/smartgit/";
-    changelog = "https://www.syntevo.com/smartgit/changelog.txt";
+    changelog = "https://www.syntevo.com/smartgit/changelog-${lib.versions.majorMinor finalAttrs.version}.txt";
     license = lib.licenses.unfree;
     mainProgram = "smartgit";
     platforms = lib.platforms.linux;
