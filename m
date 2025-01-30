From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sso-util: builds on darwin
Date: Thu, 30 Jan 2025 13:42:12 +0000
Message-ID: <377979.patch.5678e06cfbe5@nixpkgs.nixlore.dev>
In-Reply-To: <377979@nixpkgs.nixlore.dev>
References: <377979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377979/commits/5678e06cfbe5948355b9925b3416f0553c410a35
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sso-util/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-sso-util/package.nix b/pkgs/by-name/aw/aws-sso-util/package.nix
index c083f6254933..093c47dded24 100644
--- a/pkgs/by-name/aw/aws-sso-util/package.nix
+++ b/pkgs/by-name/aw/aws-sso-util/package.nix
@@ -38,6 +38,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ cterence ];
     mainProgram = "aws-sso-util";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
