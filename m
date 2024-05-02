From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wofi-emoji: add johnrtitor as maintainer
Date: Thu, 02 May 2024 02:10:26 +0000
Message-ID: <308412.patch.9adf11dea9b9@nixpkgs.nixlore.dev>
In-Reply-To: <308412@nixpkgs.nixlore.dev>
References: <308412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308412/commits/9adf11dea9b9da2fd1b6323d7c4444d83ae2093d
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wofi-emoji/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
index 1c39bbe18348..81ba584cc246 100644
--- a/pkgs/applications/misc/wofi-emoji/default.nix
+++ b/pkgs/applications/misc/wofi-emoji/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     description = "Simple emoji selector for Wayland using wofi and wl-clipboard";
     homepage = "https://github.com/Zeioth/wofi-emoji";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ymarkus ];
+    maintainers = with lib.maintainers; [ johnrtitor ymarkus ];
     platforms = lib.platforms.all;
     mainProgram = "wofi-emoji";
   };
