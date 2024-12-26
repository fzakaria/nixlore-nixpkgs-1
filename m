From: "Rishik Yalamanchili" <73787402+Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: remove Br1ght0ne and Th0rgal
Date: Thu, 26 Dec 2024 05:30:13 +0000
Message-ID: <368256.patch.c9ce97348f0a@nixpkgs.nixlore.dev>
In-Reply-To: <368256@nixpkgs.nixlore.dev>
References: <368256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368256/commits/c9ce97348f0af1041c218c4963a931b0c9aa95bf
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termius-beta/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/termius-beta/package.nix b/pkgs/by-name/te/termius-beta/package.nix
index 37ab6eae92b8..5bbc80ec6bdc 100644
--- a/pkgs/by-name/te/termius-beta/package.nix
+++ b/pkgs/by-name/te/termius-beta/package.nix
@@ -104,11 +104,7 @@ stdenv.mkDerivation rec {
     downloadPage = "https://termius.com/linux/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    maintainers = with maintainers; [
-      Br1ght0ne
-      th0rgal
-      Rishik-Y
-    ];
+    maintainers = with maintainers; [ Rishik-Y ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "termius-beta";
   };
