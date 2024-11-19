From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] fbthrift: add techknowlogick to maintainers
Date: Tue, 19 Nov 2024 15:14:48 +0000
Message-ID: <357299.patch.245f8fc34104@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/245f8fc34104f82115e3718387caf9701a912dea
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 143f253756ca08f80e47c3e411c38cc16606ce9c)
---
 pkgs/by-name/fb/fbthrift/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index 46373343695a..a189e7a66a93 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -122,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
       pierreis
       kylesferrazza
       emily
+      techknowlogick
     ];
   };
 })
