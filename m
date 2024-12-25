From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] Update pkgs/by-name/ma/manager-io/package.nix
Date: Wed, 25 Dec 2024 17:02:45 +0000
Message-ID: <368162.patch.3276b4a0ca77@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162/commits/3276b4a0ca77451bae70d519221f7703b1d5b2ad
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
---
 pkgs/by-name/ma/manager-io/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ma/manager-io/package.nix b/pkgs/by-name/ma/manager-io/package.nix
index dbe6d1a2d7b7..f9e2ac37e742 100644
--- a/pkgs/by-name/ma/manager-io/package.nix
+++ b/pkgs/by-name/ma/manager-io/package.nix
@@ -23,7 +23,6 @@ appimageTools.wrapType2 rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "x86_64-linux"
-      "x86_64-darwin"
     ];
   };
 }
