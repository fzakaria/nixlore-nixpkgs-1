From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: drop myself from maintainers
Date: Wed, 11 Sep 2024 09:59:39 +0000
Message-ID: <341174.patch.63da9c21a83e@nixpkgs.nixlore.dev>
In-Reply-To: <341174@nixpkgs.nixlore.dev>
References: <341174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341174/commits/63da9c21a83e4ff3965ebbe8409cb2aa70625aba
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use the thing since it's gone unfree, and I don't really
have a way to test it easily anymore either.
---
 pkgs/by-name/n8/n8n/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 87a6a64ea9d4..b77a39a2c3a1 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -100,7 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       freezeboy
       gepbird
-      k900
     ];
     license = licenses.sustainableUse;
     mainProgram = "n8n";
