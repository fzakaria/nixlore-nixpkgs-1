From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sysstat: adopt
Date: Mon, 28 Oct 2024 11:03:54 +0000
Message-ID: <351861.patch.bff01776a932@nixpkgs.nixlore.dev>
In-Reply-To: <351861@nixpkgs.nixlore.dev>
References: <351861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351861/commits/bff01776a93271d75cd7d328005594635f9118b6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3db12634018c7ecb0267a022f220df2142e76817)
---
 pkgs/os-specific/linux/sysstat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/sysstat/default.nix b/pkgs/os-specific/linux/sysstat/default.nix
index 303935d8adb4..038e0375f5bb 100644
--- a/pkgs/os-specific/linux/sysstat/default.nix
+++ b/pkgs/os-specific/linux/sysstat/default.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
     description = "A collection of performance monitoring tools for Linux (such as sar, iostat and pidstat)";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.eelco ];
+    maintainers = [ lib.maintainers.hensoko ];
   };
 }
