From: "peigongdsd" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] yggdrasil: add peigongdsd as maintainer
Date: Tue, 13 Aug 2024 16:05:05 +0000
Message-ID: <334423.patch.3b700bf53b0f@nixpkgs.nixlore.dev>
In-Reply-To: <334423@nixpkgs.nixlore.dev>
References: <334423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334423/commits/3b700bf53b0fe050fab7b69f7bc76bee9de50abc
X-GitHub-Login: Gordon-BP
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
