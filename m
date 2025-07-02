From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gost: add maintainer moraxyc
Date: Wed, 02 Jul 2025 06:32:39 +0000
Message-ID: <421691.patch.3c4b384db227@nixpkgs.nixlore.dev>
In-Reply-To: <421691@nixpkgs.nixlore.dev>
References: <421691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421691/commits/3c4b384db2275b0ad668f522198ced704c17fc9a
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gost/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gost/package.nix b/pkgs/by-name/go/gost/package.nix
index c185600f9fca..12bfcb8a9b08 100644
--- a/pkgs/by-name/go/gost/package.nix
+++ b/pkgs/by-name/go/gost/package.nix
@@ -40,6 +40,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       pmy
       ramblurr
+      moraxyc
     ];
     mainProgram = "gost";
   };
