From: "ahydronous" <57762816+ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] brlaser: "ahydronous" replaces "stijnDW" as maintainer
Date: Wed, 18 Sep 2024 13:29:19 +0000
Message-ID: <342800.patch.e4b52e42c6f6@nixpkgs.nixlore.dev>
In-Reply-To: <342800@nixpkgs.nixlore.dev>
References: <342800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342800/commits/e4b52e42c6f6ededdf64a412393fc3d6bd681555
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/brlaser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/drivers/brlaser/default.nix b/pkgs/misc/cups/drivers/brlaser/default.nix
index 63435434bf8c..0033656a280e 100644
--- a/pkgs/misc/cups/drivers/brlaser/default.nix
+++ b/pkgs/misc/cups/drivers/brlaser/default.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Owl-Maintain/brlaser";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ StijnDW ];
+    maintainers = with maintainers; [ ahydronous ];
   };
 }
