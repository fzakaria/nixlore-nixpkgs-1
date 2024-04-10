From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/xserver: remove prehistoric empty comment
Date: Wed, 10 Apr 2024 23:39:33 +0000
Message-ID: <303243.patch.b1bc6c81d476@nixpkgs.nixlore.dev>
In-Reply-To: <303243@nixpkgs.nixlore.dev>
References: <303243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303243/commits/b1bc6c81d4765b3ee4ba124a0024a5adc3ed5e25
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 6af66de40f50..4f2c8174b3c1 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -130,7 +130,7 @@ let
         echo >> $out
 
         echo "$config" >> $out
-      ''; # */
+      '';
 
   prefixStringLines = prefix: str:
     concatMapStringsSep "\n" (line: prefix + line) (splitString "\n" str);
