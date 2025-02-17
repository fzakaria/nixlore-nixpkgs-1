From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytdl-sub: 2025.02.05 -> 2025.02.17
Date: Mon, 17 Feb 2025 14:22:10 +0000
Message-ID: <382836.patch.fbce22ff3f2f@nixpkgs.nixlore.dev>
In-Reply-To: <382836@nixpkgs.nixlore.dev>
References: <382836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382836/commits/fbce22ff3f2f5eb0d76f9d5a6ac79cff270e863f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytdl-sub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/ytdl-sub/package.nix b/pkgs/by-name/yt/ytdl-sub/package.nix
index c0f15842904b..e47275974de2 100644
--- a/pkgs/by-name/yt/ytdl-sub/package.nix
+++ b/pkgs/by-name/yt/ytdl-sub/package.nix
@@ -8,14 +8,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "ytdl-sub";
-  version = "2025.02.05";
+  version = "2025.02.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jmbannon";
     repo = "ytdl-sub";
     tag = version;
-    hash = "sha256-HGAzug8GetDMJYLSzSl+B8mA6PLHTyexJeDFnM6Fh+I=";
+    hash = "sha256-YCzA6M3X+LF8AvTk/JcmomxOkpgTKy+/xXYJuTRXLRo=";
   };
 
   postPatch = ''
