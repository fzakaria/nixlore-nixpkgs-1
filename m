From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixd: add adamcstephens as maintainer
Date: Sat, 25 May 2024 13:46:39 +0000
Message-ID: <314596.patch.b9642b65c057@nixpkgs.nixlore.dev>
In-Reply-To: <314596@nixpkgs.nixlore.dev>
References: <314596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314596/commits/b9642b65c057a6fa72b213ae7f79d02022a92a50
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixd/package.nix b/pkgs/by-name/ni/nixd/package.nix
index 1872051d8469..b295b0b3fc94 100644
--- a/pkgs/by-name/ni/nixd/package.nix
+++ b/pkgs/by-name/ni/nixd/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/nix-community/nixd";
     changelog = "https://github.com/nix-community/nixd/releases/tag/${finalAttrs.version}";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ inclyc Ruixi-rebirth ];
+    maintainers = with lib.maintainers; [ adamcstephens inclyc Ruixi-rebirth ];
     mainProgram = "nixd";
     platforms = lib.platforms.unix;
   };
