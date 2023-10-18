From: "Florian Warzecha" <liketechnik@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpn-slice: switch maintainer to liketechnik
Date: Wed, 18 Oct 2023 20:41:02 +0000
Message-ID: <261911.patch.574317778291@nixpkgs.nixlore.dev>
In-Reply-To: <261911@nixpkgs.nixlore.dev>
References: <261911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261911/commits/57431777829131d7283e26845781dbba3b9a1b80
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/vpn-slice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
index 3fb921bb44b8..75cfe2bba0e9 100644
--- a/pkgs/tools/networking/vpn-slice/default.nix
+++ b/pkgs/tools/networking/vpn-slice/default.nix
@@ -42,6 +42,6 @@ buildPythonApplication rec {
     description =
       "vpnc-script replacement for easy and secure split-tunnel VPN setup";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ jdbaldry ];
+    maintainers = with maintainers; [ liketechnik ];
   };
 }
