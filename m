From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sysstat: adopt
Date: Fri, 25 Oct 2024 20:00:57 +0000
Message-ID: <351266.patch.7dd85f03db3c@nixpkgs.nixlore.dev>
In-Reply-To: <351266@nixpkgs.nixlore.dev>
References: <351266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351266/commits/7dd85f03db3c4151a697075dbcadd201694ff2cd
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sysstat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/sysstat/default.nix b/pkgs/os-specific/linux/sysstat/default.nix
index 2a5112e9fdd0..3d6e6528d2c5 100644
--- a/pkgs/os-specific/linux/sysstat/default.nix
+++ b/pkgs/os-specific/linux/sysstat/default.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
     description = "Collection of performance monitoring tools for Linux (such as sar, iostat and pidstat)";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.hensoko ];
   };
 }
