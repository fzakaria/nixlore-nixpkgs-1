From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcc: 0.30.0 -> 0.31.0
Date: Thu, 08 Aug 2024 06:49:34 +0000
Message-ID: <333172.patch.4cd87f9ba966@nixpkgs.nixlore.dev>
In-Reply-To: <333172@nixpkgs.nixlore.dev>
References: <333172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333172/commits/4cd87f9ba96674cc5d3d25c4e08152eb214373d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
index ae8ab4fcaccb..50d812cd1d71 100644
--- a/pkgs/by-name/bc/bcc/package.nix
+++ b/pkgs/by-name/bc/bcc/package.nix
@@ -20,15 +20,15 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "bcc";
-  version = "0.30.0";
+  version = "0.31.0";
 
   disabled = !stdenv.isLinux;
 
   src = fetchFromGitHub {
     owner = "iovisor";
     repo = "bcc";
-    rev = "v${version}";
-    hash = "sha256-ngGLGfLv2prnjhgaRPf8ea3oyy4129zGodR0Yz1QtCw=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ludgmHFOyBu1CwUiaqczmNui0J8bUBAA5QGBiado8yw=";
   };
   format = "other";
 
