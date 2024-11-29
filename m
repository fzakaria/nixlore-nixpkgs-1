From: "Ophestra Umiker" <contrib@ophivana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openh264: fix hash mismatch
Date: Fri, 29 Nov 2024 19:52:25 +0000
Message-ID: <360208.patch.f0ed58828d40@nixpkgs.nixlore.dev>
In-Reply-To: <360208@nixpkgs.nixlore.dev>
References: <360208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360208/commits/f0ed58828d4097507fa4445ecb6274a138948395
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openh264/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openh264/package.nix b/pkgs/by-name/op/openh264/package.nix
index 12048b593dd0..6e3b9757e3a6 100644
--- a/pkgs/by-name/op/openh264/package.nix
+++ b/pkgs/by-name/op/openh264/package.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/cisco/openh264/pull/3773
     (fetchpatch2 {
       name = "openh264-riscv64.patch";
-      url = "https://github.com/cisco/openh264/commit/cea886eda8fae7ba42c4819e6388ce8fc633ebf6.patch";
-      hash = "sha256-ncXuGgogXA7JcCOjGk+kBprmOErFohrYjYzZYzAbbDQ=";
+      url = "https://github.com/cisco/openh264/commit/cea886eda8fae7ba42c4819e6388ce8fc633ebf6.patch?full_index=1";
+      hash = "sha256-p7euFEdoJs/em7VYYO7/aSeRFJhySKVPFaB5rDN7SG4=";
     })
   ];
 
