From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stratovirt: remove unused libclang from build closure
Date: Tue, 03 Dec 2024 02:23:49 +0000
Message-ID: <361298.patch.ae045ab274b0@nixpkgs.nixlore.dev>
In-Reply-To: <361298@nixpkgs.nixlore.dev>
References: <361298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361298/commits/ae045ab274b0aa5e1fa4fb7dd697e96b93e04a7c
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stratovirt/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stratovirt/package.nix b/pkgs/by-name/st/stratovirt/package.nix
index a1f3fb53e043..695a021a26da 100644
--- a/pkgs/by-name/st/stratovirt/package.nix
+++ b/pkgs/by-name/st/stratovirt/package.nix
@@ -1,6 +1,6 @@
 { lib, rustPlatform, fetchgit
 , pkg-config, pixman, libcap_ng, cyrus_sasl
-, libpulseaudio, libclang, gtk3, libusbgx, alsa-lib
+, libpulseaudio, gtk3, libusbgx, alsa-lib
 , linuxHeaders, libseccomp
 }:
 
@@ -29,7 +29,6 @@ rustPlatform.buildRustPackage rec {
     gtk3
     libusbgx
     alsa-lib
-    libclang
     linuxHeaders
     libseccomp
   ];
