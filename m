From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbrola: 3.3 -> 3.3-unstable-2024-01-29
Date: Sun, 19 Jan 2025 12:28:07 +0000
Message-ID: <375038.patch.39c15b35c591@nixpkgs.nixlore.dev>
In-Reply-To: <375038@nixpkgs.nixlore.dev>
References: <375038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375038/commits/39c15b35c591b5e9e1b6cebb9a13db78d81b8d4a
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To include fixes (specifically numediart/MBROLA@d0119cc6cd8eb93b391af35d46b140d1405fd0b5 and numediart/MBROLA@19f31ebf68d74a14fe0262345c4d43b21d2ea803) that enable compilation on Darwin.
---
 pkgs/applications/audio/mbrola/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
index ade11f764c70..e025827fed7a 100644
--- a/pkgs/applications/audio/mbrola/default.nix
+++ b/pkgs/applications/audio/mbrola/default.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "mbrola";
-  version = "3.3";
+  version = "3.3-unstable-2024-01-29";
 
   meta = with lib; {
     license = licenses.agpl3Plus;
@@ -25,8 +25,8 @@ let
     src = fetchFromGitHub {
       owner = "numediart";
       repo = "MBROLA";
-      rev = version;
-      sha256 = "1w86gv6zs2cbr0731n49z8v6xxw0g8b0hzyv2iqb9mqcfh38l8zy";
+      rev = "bf17e9e1416a647979ac683657a536e8ca5d880e";
+      hash = "sha256-ZjCl1gx/6sGtpXAYO4sAh6dutjwzClQ7kZoq0WaaBlU=";
     };
 
     # required for cross compilation
