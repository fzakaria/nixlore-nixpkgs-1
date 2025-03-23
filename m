From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] readest: add eljamm as maintainer
Date: Sun, 23 Mar 2025 20:17:09 +0000
Message-ID: <392500.patch.682dc6e1a37c@nixpkgs.nixlore.dev>
In-Reply-To: <392500@nixpkgs.nixlore.dev>
References: <392500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392500/commits/682dc6e1a37c5c07a8fbca109209acbd3aacd3ca
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as requested in
https://github.com/NixOS/nixpkgs/pull/392500#issuecomment-2763240138
---
 pkgs/by-name/re/readest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index ab4defc3c0b8..1da13d2e0a4e 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -98,7 +98,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/readest/readest/releases/tag/v${finalAttrs.version}";
     mainProgram = "readest";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ eljamm ];
     platforms = lib.platforms.linux;
   };
 })
