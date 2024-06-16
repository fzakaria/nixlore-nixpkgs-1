From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firefox: add missing language packs
Date: Sun, 16 Jun 2024 14:39:06 +0000
Message-ID: <320274.patch.ec2ae3e0df54@nixpkgs.nixlore.dev>
In-Reply-To: <320274@nixpkgs.nixlore.dev>
References: <320274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320274/commits/ec2ae3e0df54e20303276bd1a5bbccc9a55dd3f9
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `fur`, `sat`, `sc`, `skr`, `tg`.
Aligned to Firefox 128
---
 nixos/modules/programs/firefox.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 7e0dec57d2da..7521708fa94f 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -162,6 +162,7 @@ in
         "ff"
         "fi"
         "fr"
+        "fur"
         "fy-NL"
         "ga-IE"
         "gd"
@@ -204,9 +205,12 @@ in
         "rm"
         "ro"
         "ru"
+        "sat"
+        "sc"
         "sco"
         "si"
         "sk"
+        "skr"
         "sl"
         "son"
         "sq"
@@ -215,6 +219,7 @@ in
         "szl"
         "ta"
         "te"
+        "tg"
         "th"
         "tl"
         "tr"
