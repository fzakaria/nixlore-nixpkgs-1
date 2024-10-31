From: =?utf-8?q?nega=E2=80=A0ive1?= <n3gative1@posteo.la>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_typo:_xfce.mouspad_=E2=86=92_xfce.mousepad?=
Date: Thu, 31 Oct 2024 14:46:21 +0000
Message-ID: <352627.patch.d676140da172@nixpkgs.nixlore.dev>
In-Reply-To: <352627@nixpkgs.nixlore.dev>
References: <352627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352627/commits/d676140da1729c8caeee9a86cb4ef90c36f82808
X-GitHub-Login: n3gative1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7a57917bd461..0a56bb49c0d0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -583,7 +583,7 @@ mapAliases {
   LASzip = laszip; # Added 2024-06-12
   LASzip2 = laszip_2; # Added 2024-06-12
   latinmodern-math = lmmath;
-  leafpad = throw "'leafpad' has been removed due to lack of maintenance upstream. Consider using 'xfce.mouspad' instead"; # Added 2024-10-19
+  leafpad = throw "'leafpad' has been removed due to lack of maintenance upstream. Consider using 'xfce.mousepad' instead"; # Added 2024-10-19
   ledger_agent = ledger-agent; # Added 2024-01-07
   lfs = dysk; # Added 2023-07-03
   libAfterImage = throw "'libAfterImage' has been removed from nixpkgs, as it's no longer in development for a long time"; # Added 2024-06-01
