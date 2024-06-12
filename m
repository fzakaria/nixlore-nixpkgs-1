From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libopus: add jopejoe1 to maintainers
Date: Wed, 12 Jun 2024 00:23:44 +0000
Message-ID: <319174.patch.436cf3aae364@nixpkgs.nixlore.dev>
In-Reply-To: <319174@nixpkgs.nixlore.dev>
References: <319174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319174/commits/436cf3aae3647c8ee98855a12a36fb8d3d9fae42
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libopus/package.nix b/pkgs/by-name/li/libopus/package.nix
index 5d03f25b4760..cdf00a244ba4 100644
--- a/pkgs/by-name/li/libopus/package.nix
+++ b/pkgs/by-name/li/libopus/package.nix
@@ -78,6 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.xiph.org/xiph/opus/-/releases/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ getchoo ];
+    maintainers = with lib.maintainers; [ getchoo jopejoe1 ];
   };
 })
