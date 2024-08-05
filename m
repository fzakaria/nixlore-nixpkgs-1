From: "peigongdsd" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yggstack: add peigongdsd as maintainer
Date: Mon, 05 Aug 2024 23:52:25 +0000
Message-ID: <332603.patch.bf2c5df29d7a@nixpkgs.nixlore.dev>
In-Reply-To: <332603@nixpkgs.nixlore.dev>
References: <332603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332603/commits/bf2c5df29d7a63a408ac55f8ca3d19a4b8edb1d8
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yg/yggstack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yg/yggstack/package.nix b/pkgs/by-name/yg/yggstack/package.nix
index de0e02fa51a7..2e67f1cbb8d3 100644
--- a/pkgs/by-name/yg/yggstack/package.nix
+++ b/pkgs/by-name/yg/yggstack/package.nix
@@ -26,6 +26,6 @@ buildGoModule rec {
     description = "Yggdrasil as SOCKS proxy / port forwarder";
     homepage = "https://yggdrasil-network.github.io/";
     license = licenses.lgpl3;
-    maintainers = with maintainers; [ ehmry ];
+    maintainers = with maintainers; [ ehmry peigongdsd ];
   };
 }
