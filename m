From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xdg-user-dirs: set meta.mainProgram
Date: Wed, 13 Mar 2024 10:42:32 +0000
Message-ID: <295580.patch.7da00fc793c1@nixpkgs.nixlore.dev>
In-Reply-To: <295580@nixpkgs.nixlore.dev>
References: <295580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295580/commits/7da00fc793c15ffbf0a73a543edbee9ae528ec7b
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-user-dirs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xd/xdg-user-dirs/package.nix b/pkgs/by-name/xd/xdg-user-dirs/package.nix
index da338359174a..f1d4e97bc7da 100644
--- a/pkgs/by-name/xd/xdg-user-dirs/package.nix
+++ b/pkgs/by-name/xd/xdg-user-dirs/package.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl2;
     maintainers = with maintainers; [ donovanglover ];
     platforms = platforms.unix;
+    mainProgram = "xdg-user-dirs-update";
   };
 })
