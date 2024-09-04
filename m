From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gex: add bot-wxt1221 as maintainers
Date: Wed, 04 Sep 2024 13:11:19 +0000
Message-ID: <339540.patch.22ec7eeb94ce@nixpkgs.nixlore.dev>
In-Reply-To: <339540@nixpkgs.nixlore.dev>
References: <339540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339540/commits/22ec7eeb94ced25f2d11856c17ae2cc1918102f5
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gex/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/gex/package.nix b/pkgs/by-name/ge/gex/package.nix
index 463890c3e8fc..2b404b98f44b 100644
--- a/pkgs/by-name/ge/gex/package.nix
+++ b/pkgs/by-name/ge/gex/package.nix
@@ -52,6 +52,7 @@ rustPlatform.buildRustPackage rec {
     ];
     maintainers = with maintainers; [
       azd325
+      bot-wxt1221
       evanrichter
       piturnah
     ];
