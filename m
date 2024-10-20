From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustdesk: mark darwin bad platforms
Date: Sun, 20 Oct 2024 01:14:42 +0000
Message-ID: <349891.patch.2cf171f9fcee@nixpkgs.nixlore.dev>
In-Reply-To: <349891@nixpkgs.nixlore.dev>
References: <349891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349891/commits/2cf171f9fceed8d24fd935e4e466bbc6dfe4c71d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires some more work to support darwin, marking as a bad platform,
for now.
---
 pkgs/by-name/ru/rustdesk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index ed94f97802dc..a1f5b2491020 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -189,5 +189,6 @@ rustPlatform.buildRustPackage rec {
       leixb
     ];
     mainProgram = "rustdesk";
+    badPlatforms = lib.platforms.darwin;
   };
 }
