From: "qskkk" <durand.romain.rd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] feat(git-fleet): add maintainer
Date: Thu, 26 Jun 2025 20:24:50 +0000
Message-ID: <420327.patch.b5e5a7d1ba77@nixpkgs.nixlore.dev>
In-Reply-To: <420327@nixpkgs.nixlore.dev>
References: <420327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420327/commits/b5e5a7d1ba771940d1740135dd781d0af3f68c43
X-GitHub-Login: qskkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-fleet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-fleet/package.nix b/pkgs/by-name/gi/git-fleet/package.nix
index 67b952ef6110..a14505b12138 100644
--- a/pkgs/by-name/gi/git-fleet/package.nix
+++ b/pkgs/by-name/gi/git-fleet/package.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation (
       homepage = "https://github.com/qskkk/git-fleet";
       changelog = "https://github.com/qskkk/git-fleet/releases/tag/v${finalAttrs.version}";
       license = lib.licenses.gpl3Only;
-      maintainers = with lib.maintainers; [ ]; # Add your maintainer name here
+      maintainers = with lib.maintainers; [ qskkk ];
       mainProgram = "gf";
       platforms = [
         "x86_64-linux"
