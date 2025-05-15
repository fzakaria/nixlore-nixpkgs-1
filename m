From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] heimdall: Add timschumi to maintainers
Date: Thu, 15 May 2025 21:18:40 +0000
Message-ID: <407464.patch.6a293f6a8128@nixpkgs.nixlore.dev>
In-Reply-To: <407464@nixpkgs.nixlore.dev>
References: <407464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407464/commits/6a293f6a8128f3a1925ad186bff3108a39a35189
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heimdall/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
index 972811d010c8..6ab267055764 100644
--- a/pkgs/by-name/he/heimdall/package.nix
+++ b/pkgs/by-name/he/heimdall/package.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
       + lib.optionalString stdenv.hostPlatform.isWindows ".exe";
     maintainers = with lib.maintainers; [
       surfaceflinger
+      timschumi
     ];
     platforms = with lib.platforms; unix ++ windows;
   };
