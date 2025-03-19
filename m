From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nimble: add daylinmorgan as maintainer
Date: Wed, 19 Mar 2025 18:19:47 +0000
Message-ID: <391348.patch.cb9af915344b@nixpkgs.nixlore.dev>
In-Reply-To: <391348@nixpkgs.nixlore.dev>
References: <391348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391348/commits/cb9af915344bb9d445119093193e7fe34821f719
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimble/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
index 6ae6fa28fde7..55883d1bcb1b 100644
--- a/pkgs/by-name/ni/nimble/package.nix
+++ b/pkgs/by-name/ni/nimble/package.nix
@@ -41,6 +41,7 @@ buildNimPackage (
       homepage = "https://github.com/nim-lang/nimble";
       license = lib.licenses.bsd3;
       mainProgram = "nimble";
+      maintainers = [ lib.maintainers.daylinmorgan ];
     };
   }
 )
