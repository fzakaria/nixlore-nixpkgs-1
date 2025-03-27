From: "Emily Flion" <emneo@kreog.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] concord: change maintainer to sigmanificient
Date: Thu, 27 Mar 2025 13:46:45 +0000
Message-ID: <393739.patch.977e51bf9067@nixpkgs.nixlore.dev>
In-Reply-To: <393739@nixpkgs.nixlore.dev>
References: <393739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393739/commits/977e51bf906731b49ccba5a0da385a17bba705f8
X-GitHub-Login: emneo-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Emily Flion <emneo@kreog.com>
---
 pkgs/by-name/co/concord/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/concord/package.nix b/pkgs/by-name/co/concord/package.nix
index 5f65b6a0258b..b2e1659f5c9b 100644
--- a/pkgs/by-name/co/concord/package.nix
+++ b/pkgs/by-name/co/concord/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://cogmasters.github.io/concord/";
     changelog = "https://github.com/Cogmasters/concord/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emneo ];
+    maintainers = with lib.maintainers; [ sigmanificient ];
     platforms = lib.platforms.unix;
   };
 })
