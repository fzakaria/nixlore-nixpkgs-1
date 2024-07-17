From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-5: remove dtzWill as maintainer [orphan]
Date: Wed, 17 Jul 2024 16:23:53 +0000
Message-ID: <327964.patch.c5aa149ef9d8@nixpkgs.nixlore.dev>
In-Reply-To: <327964@nixpkgs.nixlore.dev>
References: <327964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327964/commits/c5aa149ef9d87cc49f4861b5cc9f054aa31d614d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since theey is not active in a long span of time.
---
 pkgs/shells/bash/5.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index a757834a4f2d..578e338dcb0e 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -154,7 +154,7 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.gpl3Plus;
     platforms = platforms.all;
-    maintainers = with maintainers; [ dtzWill ];
+    maintainers = with maintainers; [ ];
     mainProgram = "bash";
   };
 }
