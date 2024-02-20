From: "Soenke Klinger" <klinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: added nvidiaLegacy driver version 470 to available options in nixos manual
Date: Tue, 20 Feb 2024 18:25:16 +0000
Message-ID: <290231.patch.aa5054d22574@nixpkgs.nixlore.dev>
In-Reply-To: <290231@nixpkgs.nixlore.dev>
References: <290231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290231/commits/aa5054d225744da09b1428c040d60f49027e96fe
X-GitHub-Login: klinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its possible to install the nvidiaLegacy470 driver for the slightly outdated GPUs, but the documentation only has the hints how to install the drivers for the even older GPUs.
---
 nixos/doc/manual/configuration/x-windows.chapter.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
index 0451e4d25265..bf1872ae01ac 100644
--- a/nixos/doc/manual/configuration/x-windows.chapter.md
+++ b/nixos/doc/manual/configuration/x-windows.chapter.md
@@ -150,6 +150,7 @@ Or if you have an older card, you may have to use one of the legacy
 drivers:
 
 ```nix
+services.xserver.videoDrivers = [ "nvidiaLegacy470" ];
 services.xserver.videoDrivers = [ "nvidiaLegacy390" ];
 services.xserver.videoDrivers = [ "nvidiaLegacy340" ];
 services.xserver.videoDrivers = [ "nvidiaLegacy304" ];
