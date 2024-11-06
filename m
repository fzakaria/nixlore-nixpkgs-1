From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashrom: Remove Felix Singer from maintainers
Date: Wed, 06 Nov 2024 11:36:48 +0000
Message-ID: <353996.patch.14d8240756d1@nixpkgs.nixlore.dev>
In-Reply-To: <353996@nixpkgs.nixlore.dev>
References: <353996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353996/commits/14d8240756d10e6c5f45833ad335e5b426df2612
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not involved in flashrom and I don't use it anymore, since it was
forked to flashprog a while ago. So I'm dropping my maintainership.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/tools/misc/flashrom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
index 744876ffb62e..4eb39970e84f 100644
--- a/pkgs/tools/misc/flashrom/default.nix
+++ b/pkgs/tools/misc/flashrom/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.flashrom.org";
     description = "Utility for reading, writing, erasing and verifying flash ROM chips";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fpletz felixsinger ];
+    maintainers = with maintainers; [ fpletz ];
     platforms = platforms.all;
     mainProgram = "flashrom";
   };
