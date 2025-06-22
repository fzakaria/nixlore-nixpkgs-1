From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libxmp: add marcin-serwin as a maintainer
Date: Sun, 22 Jun 2025 16:30:26 +0000
Message-ID: <419035.patch.bd515730f12e@nixpkgs.nixlore.dev>
In-Reply-To: <419035@nixpkgs.nixlore.dev>
References: <419035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419035/commits/bd515730f12ed838822f64c6727455fb4b188db2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8861f73b345efe4aefe0858910bf16c23e0a3369)
---
 pkgs/by-name/li/libxmp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libxmp/package.nix b/pkgs/by-name/li/libxmp/package.nix
index 8bcd45813903..c5d177117f59 100644
--- a/pkgs/by-name/li/libxmp/package.nix
+++ b/pkgs/by-name/li/libxmp/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
       over 90 mainstream and obscure module formats including Protracker (MOD),
       Scream Tracker 3 (S3M), Fast Tracker II (XM), and Impulse Tracker (IT).
     '';
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ marcin-serwin ];
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
