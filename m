From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isponsorblocktv: relax rich, unbreak
Date: Thu, 14 Nov 2024 03:15:10 +0000
Message-ID: <355806.patch.736cd65982c0@nixpkgs.nixlore.dev>
In-Reply-To: <355806@nixpkgs.nixlore.dev>
References: <355806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355806/commits/736cd65982c09c88229b82996f985a3078517987
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isponsorblocktv/pypackage.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/is/isponsorblocktv/pypackage.nix b/pkgs/by-name/is/isponsorblocktv/pypackage.nix
index 949895763e11..788f52221b63 100644
--- a/pkgs/by-name/is/isponsorblocktv/pypackage.nix
+++ b/pkgs/by-name/is/isponsorblocktv/pypackage.nix
@@ -56,6 +56,7 @@ buildPythonApplication rec {
     "pyytlounge"
     "textual-slider"
     "textual"
+    "rich"
   ];
 
   meta = {
