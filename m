From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lha: add @momeemt to the maintainers
Date: Wed, 08 Jan 2025 03:16:17 +0000
Message-ID: <372014.patch.fd1cc0746a81@nixpkgs.nixlore.dev>
In-Reply-To: <372014@nixpkgs.nixlore.dev>
References: <372014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372014/commits/fd1cc0746a81d9dbf5804f7c53dccaa54a7b2fb5
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lh/lha/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lh/lha/package.nix b/pkgs/by-name/lh/lha/package.nix
index 0c63f8418c6f..ad3da2237676 100644
--- a/pkgs/by-name/lh/lha/package.nix
+++ b/pkgs/by-name/lh/lha/package.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       sander
+      momeemt
     ];
     # Some of the original LHa code has been rewritten and the current author
     # considers adopting a "true" free and open source license for it.
