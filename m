From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sxhkd: set mainProgram
Date: Mon, 06 Nov 2023 01:06:45 +0000
Message-ID: <265761.patch.ba9d306e05c0@nixpkgs.nixlore.dev>
In-Reply-To: <265761@nixpkgs.nixlore.dev>
References: <265761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265761/commits/ba9d306e05c0699e5dbaddb940c6a0af1657240b
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/sxhkd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/X11/sxhkd/default.nix b/pkgs/tools/X11/sxhkd/default.nix
index ab15c38168e2..998548133dab 100644
--- a/pkgs/tools/X11/sxhkd/default.nix
+++ b/pkgs/tools/X11/sxhkd/default.nix
@@ -48,5 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.bsd2;
     maintainers = with maintainers; [ vyp AndersonTorres ncfavier ];
     platforms = platforms.linux;
+    mainProgram = "sxhkd";
   };
 })
