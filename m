From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfel: Specify meta.mainProgram
Date: Wed, 26 Mar 2025 04:37:02 +0000
Message-ID: <393291.patch.d308c767da88@nixpkgs.nixlore.dev>
In-Reply-To: <393291@nixpkgs.nixlore.dev>
References: <393291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393291/commits/d308c767da887ee5ffe28d7b2a1bb658e75bc16f
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/xf/xfel/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xf/xfel/package.nix b/pkgs/by-name/xf/xfel/package.nix
index bd18d0ffcb5f..ca3ee9a3071a 100644
--- a/pkgs/by-name/xf/xfel/package.nix
+++ b/pkgs/by-name/xf/xfel/package.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ felixsinger ];
     platforms = lib.platforms.linux;
+    mainProgram = "xfel";
   };
 }
