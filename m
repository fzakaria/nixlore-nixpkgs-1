From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fnott: add jmbaur as maintainer
Date: Tue, 23 Jul 2024 03:46:44 +0000
Message-ID: <329325.patch.54310029a5a2@nixpkgs.nixlore.dev>
In-Reply-To: <329325@nixpkgs.nixlore.dev>
References: <329325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329325/commits/54310029a5a2b0f36b875a30b5b1b93ee7090c5d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fnott/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fn/fnott/package.nix b/pkgs/by-name/fn/fnott/package.nix
index 605d79cf5ac7..0aac66bbeffb 100644
--- a/pkgs/by-name/fn/fnott/package.nix
+++ b/pkgs/by-name/fn/fnott/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     changelog = "https://codeberg.org/dnkl/fnott/src/tag/${src.rev}/CHANGELOG.md";
     description = "Keyboard driven and lightweight Wayland notification daemon for wlroots-based compositors";
     license = with lib.licenses; [ mit zlib ];
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ jmbaur ];
     mainProgram = "fnott";
     platforms = lib.platforms.linux;
   };
