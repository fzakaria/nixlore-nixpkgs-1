From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buf: remove aaronjheng from maintainers
Date: Mon, 14 Jul 2025 00:33:57 +0000
Message-ID: <424962.patch.4077be175635@nixpkgs.nixlore.dev>
In-Reply-To: <424962@nixpkgs.nixlore.dev>
References: <424962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424962/commits/4077be17563597eeaf6fdf04eb6117ab495e0df5
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buf/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bu/buf/package.nix b/pkgs/by-name/bu/buf/package.nix
index b5bf7fd05713..0ca381100788 100644
--- a/pkgs/by-name/bu/buf/package.nix
+++ b/pkgs/by-name/bu/buf/package.nix
@@ -90,7 +90,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       jk
       lrewega
-      aaronjheng
     ];
     mainProgram = "buf";
   };
