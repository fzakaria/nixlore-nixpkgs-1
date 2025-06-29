From: "x71c9" <108585118+x71c9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/by-name/at/atar/package.nix
Date: Sun, 29 Jun 2025 10:32:20 +0000
Message-ID: <420955.patch.74034ed1c334@nixpkgs.nixlore.dev>
In-Reply-To: <420955@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955/commits/74034ed1c334466d6740a5a92f4cadf2e837e0a7
X-GitHub-Login: x71c9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/at/atar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/at/atar/package.nix b/pkgs/by-name/at/atar/package.nix
index 7231c3693010..dbeeb9de4189 100644
--- a/pkgs/by-name/at/atar/package.nix
+++ b/pkgs/by-name/at/atar/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
