From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ng-log: add superherointj as maintainer
Date: Fri, 20 Jun 2025 22:31:27 +0000
Message-ID: <418565.patch.f4a7fc75514b@nixpkgs.nixlore.dev>
In-Reply-To: <418565@nixpkgs.nixlore.dev>
References: <418565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418565/commits/f4a7fc75514b84679a03c8db28435cc29b5fa3b4
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ng-log/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ng-log/package.nix b/pkgs/by-name/ng/ng-log/package.nix
index 7abcf350d9ff..a104bc4b2027 100644
--- a/pkgs/by-name/ng/ng-log/package.nix
+++ b/pkgs/by-name/ng/ng-log/package.nix
@@ -95,6 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://ng-log.github.io/ng-log/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ superherointj ];
   };
 })
