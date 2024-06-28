From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amber-lang: add aleksana as maintainer
Date: Fri, 28 Jun 2024 12:28:46 +0000
Message-ID: <323134.patch.8f5e7380aa6d@nixpkgs.nixlore.dev>
In-Reply-To: <323134@nixpkgs.nixlore.dev>
References: <323134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323134/commits/8f5e7380aa6df663fe415438ba8c4c4aaab2f6b2
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-lang/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
index 7d6586c7bbfd..1ab8c493eebb 100644
--- a/pkgs/by-name/am/amber-lang/package.nix
+++ b/pkgs/by-name/am/amber-lang/package.nix
@@ -53,6 +53,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [
       cafkafk
       uncenter
+      aleksana
     ];
     platforms = platforms.unix;
   };
