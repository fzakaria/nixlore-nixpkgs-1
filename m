From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fnott: add eclairevoyant as maintainer
Date: Tue, 23 Jul 2024 03:46:45 +0000
Message-ID: <329325.patch.7a83c6a42493@nixpkgs.nixlore.dev>
In-Reply-To: <329325@nixpkgs.nixlore.dev>
References: <329325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329325/commits/7a83c6a4249318afe0d9a65bcf04f5c27c37c806
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fnott/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fn/fnott/package.nix b/pkgs/by-name/fn/fnott/package.nix
index 0aac66bbeffb..008abcc7e997 100644
--- a/pkgs/by-name/fn/fnott/package.nix
+++ b/pkgs/by-name/fn/fnott/package.nix
@@ -62,7 +62,10 @@ stdenv.mkDerivation rec {
     changelog = "https://codeberg.org/dnkl/fnott/src/tag/${src.rev}/CHANGELOG.md";
     description = "Keyboard driven and lightweight Wayland notification daemon for wlroots-based compositors";
     license = with lib.licenses; [ mit zlib ];
-    maintainers = with lib.maintainers; [ jmbaur ];
+    maintainers = with lib.maintainers; [
+      jmbaur
+      eclairevoyant
+    ];
     mainProgram = "fnott";
     platforms = lib.platforms.linux;
   };
