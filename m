From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isponsorblocktv: fix build
Date: Tue, 11 Feb 2025 12:47:25 +0000
Message-ID: <381148.patch.9c1765f2cced@nixpkgs.nixlore.dev>
In-Reply-To: <381148@nixpkgs.nixlore.dev>
References: <381148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381148/commits/9c1765f2cced2d0e0b62af96bfbdad2c8bec77e3
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isponsorblocktv/pypackage.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/is/isponsorblocktv/pypackage.nix b/pkgs/by-name/is/isponsorblocktv/pypackage.nix
index 788f52221b63..8152e14bcce7 100644
--- a/pkgs/by-name/is/isponsorblocktv/pypackage.nix
+++ b/pkgs/by-name/is/isponsorblocktv/pypackage.nix
@@ -57,6 +57,7 @@ buildPythonApplication rec {
     "textual-slider"
     "textual"
     "rich"
+    "xmltodict"
   ];
 
   meta = {
