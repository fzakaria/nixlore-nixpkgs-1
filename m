From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bilibili: add bot-wxt1221 as maintainer
Date: Tue, 06 Aug 2024 14:00:47 +0000
Message-ID: <332733.patch.6498cc6cf5d2@nixpkgs.nixlore.dev>
In-Reply-To: <332733@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733/commits/6498cc6cf5d270fc5cc80fb23848f6b572c83caf
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bilibili/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
index fc03dcc1d139..b66c25485736 100644
--- a/pkgs/by-name/bi/bilibili/package.nix
+++ b/pkgs/by-name/bi/bilibili/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       jedsek
       kashw2
+      bot-wxt1221
     ];
     platforms = [
       "x86_64-linux"
