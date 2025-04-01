From: "supinie" <86788874+supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] briar-desktop: adds supinie to maintainers
Date: Tue, 01 Apr 2025 11:48:25 +0000
Message-ID: <395152.patch.17018c8a4136@nixpkgs.nixlore.dev>
In-Reply-To: <395152@nixpkgs.nixlore.dev>
References: <395152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395152/commits/17018c8a4136d97a91c6795193bdb1cb0ab9bf01
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/briar-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/briar-desktop/package.nix b/pkgs/by-name/br/briar-desktop/package.nix
index 258f25b4abd9..3aa6ac2e5751 100644
--- a/pkgs/by-name/br/briar-desktop/package.nix
+++ b/pkgs/by-name/br/briar-desktop/package.nix
@@ -63,7 +63,10 @@ stdenv.mkDerivation rec {
     mainProgram = "briar-desktop";
     homepage = "https://code.briarproject.org/briar/briar-desktop";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ onny ];
+    maintainers = with maintainers; [
+      onny
+      supinie
+    ];
     platforms = [ "x86_64-linux" ];
   };
 }
