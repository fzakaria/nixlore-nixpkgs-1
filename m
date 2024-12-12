From: "Alesya Huzik" <mail@alesya.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtm: remove myself from maintainers
Date: Thu, 12 Dec 2024 02:46:46 +0000
Message-ID: <364434.patch.0ea510460ea0@nixpkgs.nixlore.dev>
In-Reply-To: <364434@nixpkgs.nixlore.dev>
References: <364434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364434/commits/0ea510460ea0375d0f63383aad12f12dcc7ae538
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use vtm, and while I packaged it because I was curious about it, someone automated it's updates and I keep getting pinged for PRs that I don't care for.
---
 pkgs/by-name/vt/vtm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vt/vtm/package.nix b/pkgs/by-name/vt/vtm/package.nix
index 9e321cf70845..bf7d4b340890 100644
--- a/pkgs/by-name/vt/vtm/package.nix
+++ b/pkgs/by-name/vt/vtm/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://vtm.netxs.online/";
     license = lib.licenses.mit;
     mainProgram = "vtm";
-    maintainers = with lib.maintainers; [ ahuzik ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.all;
   };
 })
