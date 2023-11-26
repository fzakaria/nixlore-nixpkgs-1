From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fnott: set `meta.mainProgram`
Date: Sun, 26 Nov 2023 16:14:31 +0000
Message-ID: <270182.patch.6f0c0f24e3ac@nixpkgs.nixlore.dev>
In-Reply-To: <270182@nixpkgs.nixlore.dev>
References: <270182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270182/commits/6f0c0f24e3ac8d1142be684ccd860a89eb6ca7fd
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fnott/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
index c46ce82ea3ff..c54bd435526b 100644
--- a/pkgs/applications/misc/fnott/default.nix
+++ b/pkgs/applications/misc/fnott/default.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation rec {
     description = "Keyboard driven and lightweight Wayland notification daemon for wlroots-based compositors";
     license = with licenses; [ mit zlib ];
     maintainers = with maintainers; [ polykernel ];
+    mainProgram = "fnott";
     platforms = platforms.linux;
   };
 }
