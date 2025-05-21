From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] chafa: add prince213 to maintainers
Date: Wed, 21 May 2025 08:48:35 +0000
Message-ID: <409337.patch.e17f5a39511b@nixpkgs.nixlore.dev>
In-Reply-To: <409337@nixpkgs.nixlore.dev>
References: <409337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409337/commits/e17f5a39511b2426a2230385962b1c3bd5f466bf
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chafa/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index ef46ea903727..326afa37a5db 100644
--- a/pkgs/by-name/ch/chafa/package.nix
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -77,7 +77,10 @@ stdenv.mkDerivation rec {
     homepage = "https://hpjansson.org/chafa/";
     license = licenses.lgpl3Plus;
     platforms = platforms.all;
-    maintainers = [ maintainers.mog ];
+    maintainers = with maintainers; [
+      mog
+      prince213
+    ];
     mainProgram = "chafa";
   };
 }
