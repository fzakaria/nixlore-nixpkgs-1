From: "FlafyDev" <flafyarazi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: add RequestAddress to network sectionDHCPv4
Date: Fri, 20 Dec 2024 16:26:06 +0000
Message-ID: <366864.patch.40086fb0ea36@nixpkgs.nixlore.dev>
In-Reply-To: <366864@nixpkgs.nixlore.dev>
References: <366864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366864/commits/40086fb0ea36cb4917cf3fbf0449bd8896ad6aa3
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 130d6098b1e2..859f43b2d50a 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -869,6 +869,7 @@ let
           "DUIDType"
           "DUIDRawData"
           "IAID"
+          "RequestAddress"
           "RequestBroadcast"
           "RouteMetric"
           "RouteTable"
