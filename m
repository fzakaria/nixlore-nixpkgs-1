From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] premake5: addd sarahec as maintainer
Date: Sat, 03 May 2025 03:34:59 +0000
Message-ID: <403805.patch.5471af1bc7b0@nixpkgs.nixlore.dev>
In-Reply-To: <403805@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805/commits/5471af1bc7b07948f5df64cb162320764c9a68a1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/premake/5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
index 56cf1062c7fd..8a60b708fc78 100644
--- a/pkgs/development/tools/misc/premake/5.nix
+++ b/pkgs/development/tools/misc/premake/5.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple build configuration and project generation tool using lua";
     mainProgram = "premake5";
     license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.sarahec ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
