From: "Manuel Mendez" <github@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wezterm: Drop thiagokokada as maintainer
Date: Mon, 30 Jun 2025 18:27:35 +0000
Message-ID: <421309.patch.5ad6d40ca3a2@nixpkgs.nixlore.dev>
In-Reply-To: <421309@nixpkgs.nixlore.dev>
References: <421309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421309/commits/5ad6d40ca3a216427dfa6b9353952f8659965281
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/421309#issuecomment-3024157345
---
 pkgs/by-name/we/wezterm/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index b18c541b76c7..7c878ce24e3f 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -168,7 +168,6 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [
       mimame
       SuperSandro2000
-      thiagokokada
     ];
   };
 }
