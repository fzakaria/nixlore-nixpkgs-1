From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] ldm: add homepage
Date: Sat, 22 Mar 2025 13:09:08 +0000
Message-ID: <392090.patch.8d54d26eefa8@nixpkgs.nixlore.dev>
In-Reply-To: <392090@nixpkgs.nixlore.dev>
References: <392090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392090/commits/8d54d26eefa828b7747f46adca9eb7055c62d7fa
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ld/ldm/package.nix b/pkgs/by-name/ld/ldm/package.nix
index 3edf44094f43..d0a850ee2f6d 100644
--- a/pkgs/by-name/ld/ldm/package.nix
+++ b/pkgs/by-name/ld/ldm/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Lightweight device mounter, with libudev as only dependency";
+    homepage = "https://github.com/LemonBoy/ldm";
     mainProgram = "ldm";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
