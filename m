From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dump: restrict platforms
Date: Mon, 02 Dec 2024 15:00:59 +0000
Message-ID: <361118.patch.8fd1cde4da17@nixpkgs.nixlore.dev>
In-Reply-To: <361118@nixpkgs.nixlore.dev>
References: <361118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361118/commits/8fd1cde4da17924a43325a3db8568519f3506d20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dump/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/du/dump/package.nix b/pkgs/by-name/du/dump/package.nix
index b050b93e7d72..27e074be4761 100644
--- a/pkgs/by-name/du/dump/package.nix
+++ b/pkgs/by-name/du/dump/package.nix
@@ -21,5 +21,6 @@ stdenv.mkDerivation rec {
     description = "Linux Ext2 filesystem dump/restore utilities";
     license = licenses.bsd3;
     maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
   };
 }
