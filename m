From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] Update pkgs/by-name/ma/managerio/package.nix
Date: Wed, 25 Dec 2024 03:06:13 +0000
Message-ID: <368056.patch.8eec941b3c07@nixpkgs.nixlore.dev>
In-Reply-To: <368056@nixpkgs.nixlore.dev>
References: <368056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368056/commits/8eec941b3c07752d7adf239c9d4ffea108f6d2f9
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/by-name/ma/managerio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/managerio/package.nix b/pkgs/by-name/ma/managerio/package.nix
index 0fabaa3c5542..cc4563d3f3be 100644
--- a/pkgs/by-name/ma/managerio/package.nix
+++ b/pkgs/by-name/ma/managerio/package.nix
@@ -12,7 +12,7 @@ appimageTools.wrapType2 rec {
   };
   meta = {
     description = "Accounting software. Available for Windows, Mac and Linux.";
-    homepage = "https://github.com/Manager-io/Manager";
+    homepage = "https://www.manager.io/";
     maintainers = with lib.maintainers; [ darwincereska ];
   };
 }
