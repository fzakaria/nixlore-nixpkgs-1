From: "Lukasz Czaplinski" <scoiatael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix trailing whitespace
Date: Tue, 03 Dec 2024 12:55:57 +0000
Message-ID: <361441.patch.b85161462fbe@nixpkgs.nixlore.dev>
In-Reply-To: <361441@nixpkgs.nixlore.dev>
References: <361441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361441/commits/b85161462fbe83073d58459dcd34a030c8e2da5b
X-GitHub-Login: scoiatael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wooting-udev-rules/wooting.rules | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wooting-udev-rules/wooting.rules b/pkgs/by-name/wo/wooting-udev-rules/wooting.rules
index f06e748f7ab8..6d618caeaa4c 100644
--- a/pkgs/by-name/wo/wooting-udev-rules/wooting.rules
+++ b/pkgs/by-name/wo/wooting-udev-rules/wooting.rules
@@ -3,7 +3,7 @@
 SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="ff01", TAG+="uaccess"
 SUBSYSTEM=="usb", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="ff01", TAG+="uaccess"
 
-# Wooting One update mode 
+# Wooting One update mode
 
 SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess"
 
@@ -13,7 +13,7 @@ SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="ua
 SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="ff02", TAG+="uaccess"
 SUBSYSTEM=="usb", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="ff02", TAG+="uaccess"
 
-# Wooting Two update mode  
+# Wooting Two update mode
 
 SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2403", TAG+="uaccess"
 
