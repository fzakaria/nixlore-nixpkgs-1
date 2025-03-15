From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] liblsl: remove `meta.mainProgram`
Date: Sat, 15 Mar 2025 01:58:15 +0000
Message-ID: <389995.patch.696a0dfda4d9@nixpkgs.nixlore.dev>
In-Reply-To: <389995@nixpkgs.nixlore.dev>
References: <389995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389995/commits/696a0dfda4d9c4833deb1c585af442d968f355ac
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation does not provide a `liblsl` binary.
---
 pkgs/by-name/li/liblsl/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
index 36519bd2b40f..686f93fd7320 100644
--- a/pkgs/by-name/li/liblsl/package.nix
+++ b/pkgs/by-name/li/liblsl/package.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/sccn/liblsl/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ abcsds ];
-    mainProgram = "liblsl";
     platforms = lib.platforms.all;
   };
 }
