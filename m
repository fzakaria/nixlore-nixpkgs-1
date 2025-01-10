From: "moenchbohne" <122054278+moenchbohne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] deskthing: init at 0.10.3
Date: Fri, 10 Jan 2025 15:50:59 +0000
Message-ID: <372690.patch.96a8a32690af@nixpkgs.nixlore.dev>
In-Reply-To: <372690@nixpkgs.nixlore.dev>
References: <372690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372690/commits/96a8a32690af136149dd7e71e26ca6ffe734747e
X-GitHub-Login: moenchbohne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixfmt
---
 pkgs/by-name/de/deskthing/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deskthing/default.nix b/pkgs/by-name/de/deskthing/default.nix
index 33f99f71f765..1f59e31b3e5c 100644
--- a/pkgs/by-name/de/deskthing/default.nix
+++ b/pkgs/by-name/de/deskthing/default.nix
@@ -33,4 +33,4 @@ appimageTools.wrapType2 rec {
     mainProgram = "deskthing";
     platforms = [ "x86_64-linux" ];
   };
-}
\ No newline at end of file
+}
