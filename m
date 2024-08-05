From: "peigongdsd" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yggdrasil: add peigongdsd as maintainer
Date: Mon, 05 Aug 2024 22:57:28 +0000
Message-ID: <332591.patch.94297aee77b1@nixpkgs.nixlore.dev>
In-Reply-To: <332591@nixpkgs.nixlore.dev>
References: <332591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332591/commits/94297aee77b164a1f84f737f8b77c41e1378caa9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5a19f5e190471d312bd6ec7928c666bc83ecb38)
---
 pkgs/by-name/yg/yggdrasil/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yg/yggdrasil/package.nix b/pkgs/by-name/yg/yggdrasil/package.nix
index e4dc72a0cf70..009e9e6af911 100644
--- a/pkgs/by-name/yg/yggdrasil/package.nix
+++ b/pkgs/by-name/yg/yggdrasil/package.nix
@@ -30,6 +30,6 @@ buildGoModule rec {
       "An experiment in scalable routing as an encrypted IPv6 overlay network";
     homepage = "https://yggdrasil-network.github.io/";
     license = licenses.lgpl3;
-    maintainers = with maintainers; [ ehmry gazally lassulus ];
+    maintainers = with maintainers; [ ehmry gazally lassulus peigongdsd ];
   };
 }
