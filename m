From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] odin: remove myself from maintainers
Date: Thu, 23 Jan 2025 16:49:21 +0000
Message-ID: <376173.patch.1c7df71881ae@nixpkgs.nixlore.dev>
In-Reply-To: <376173@nixpkgs.nixlore.dev>
References: <376173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376173/commits/1c7df71881aeb20b3bd216c91d14360eb48c58cd
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 6aa3f7ed1606..d6669f2e0a32 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -91,7 +91,6 @@ stdenv.mkDerivation {
     mainProgram = "odin";
     maintainers = with lib.maintainers; [
       astavie
-      znaniye
     ];
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isMusl;
