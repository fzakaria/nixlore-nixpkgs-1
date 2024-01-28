From: "Paul Haerle" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] resolv_wrapper: fix meta description & homepage
Date: Sun, 28 Jan 2024 16:36:55 +0000
Message-ID: <284567.patch.5cec5994df8a@nixpkgs.nixlore.dev>
In-Reply-To: <284567@nixpkgs.nixlore.dev>
References: <284567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284567/commits/5cec5994df8a55ee99472615c631d4c08be6a338
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those where seemingly copied over from uid_wrapper by mistake.
---
 pkgs/development/libraries/resolv_wrapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/resolv_wrapper/default.nix b/pkgs/development/libraries/resolv_wrapper/default.nix
index 58863d6e2642..0465aafab51a 100644
--- a/pkgs/development/libraries/resolv_wrapper/default.nix
+++ b/pkgs/development/libraries/resolv_wrapper/default.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config ];
 
   meta = with lib; {
-    description = "A wrapper for the user, group and hosts NSS API";
-    homepage = "https://git.samba.org/?p=uid_wrapper.git;a=summary;";
+    description = "A wrapper for DNS name resolving or DNS faking";
+    homepage = "https://git.samba.org/?p=resolv_wrapper.git;a=summary;";
     license = licenses.bsd3;
     platforms = platforms.linux;
   };
