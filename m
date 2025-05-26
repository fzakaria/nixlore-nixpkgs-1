From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smtp4dev: add defelo as maintainer
Date: Mon, 26 May 2025 21:07:10 +0000
Message-ID: <411238.patch.44b108efca5e@nixpkgs.nixlore.dev>
In-Reply-To: <411238@nixpkgs.nixlore.dev>
References: <411238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411238/commits/44b108efca5e7f7daa855ce7c92f8e97a9732590
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smtp4dev/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
index 9bf28dcf869e..7a4abeaa4a71 100644
--- a/pkgs/by-name/sm/smtp4dev/package.nix
+++ b/pkgs/by-name/sm/smtp4dev/package.nix
@@ -57,6 +57,7 @@ buildDotnetModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       rucadi
       jchw
+      defelo
     ];
     platforms = lib.platforms.unix;
   };
