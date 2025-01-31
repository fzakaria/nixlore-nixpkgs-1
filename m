From: "Johannes Arnold" <johannes@rnold.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] broadcom_sta: add j0hax as maintainer
Date: Fri, 31 Jan 2025 20:40:26 +0000
Message-ID: <378349.patch.fcef091b7b70@nixpkgs.nixlore.dev>
In-Reply-To: <378349@nixpkgs.nixlore.dev>
References: <378349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378349/commits/fcef091b7b70b1d003c71a93f4d192ac918ea331
X-GitHub-Login: bpresles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6603faa87233b492bbb4348370f4357c85403e08)
---
 pkgs/os-specific/linux/broadcom-sta/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
index 753830c70049..6748c98d9617 100644
--- a/pkgs/os-specific/linux/broadcom-sta/default.nix
+++ b/pkgs/os-specific/linux/broadcom-sta/default.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation {
     description = "Kernel module driver for some Broadcom's wireless cards";
     homepage = "http://www.broadcom.com/support/802.11/linux_sta.php";
     license = lib.licenses.unfreeRedistributable;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.j0hax ];
     platforms = lib.platforms.linux;
   };
 }
