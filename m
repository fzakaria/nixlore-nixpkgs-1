From: "Karun Sandhu" <129101708+MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpnc: unstable-2024-12-20 -> unstable-2025-06-16
Date: Mon, 16 Jun 2025 21:20:00 +0000
Message-ID: <417358.patch.0b3faba1eb50@nixpkgs.nixlore.dev>
In-Reply-To: <417358@nixpkgs.nixlore.dev>
References: <417358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417358/commits/0b3faba1eb50a01ec92e029b5f46bc847b054e47
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpnc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vp/vpnc/package.nix b/pkgs/by-name/vp/vpnc/package.nix
index d6b8630984a5..e38018db7aeb 100644
--- a/pkgs/by-name/vp/vpnc/package.nix
+++ b/pkgs/by-name/vp/vpnc/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "vpnc";
-  version = "unstable-2024-12-20";
+  version = "unstable-2025-06-16";
 
   src = fetchFromGitHub {
     owner = "streambinder";
     repo = "vpnc";
-    rev = "d58afaaafb6a43cb21bb08282b54480d7b2cc6ab";
-    sha256 = "sha256-79DaK1s+YmROKbcWIXte+GZh0qq9LAQlSmczooR86H8=";
+    rev = "6a70db13f6e9201101e1c4890393566be6000e6a";
+    sha256 = "sha256-8XgEoQn7hz/eU7w+jqxYUBuOpAQlc+2qTj1mcDMHK30=";
     fetchSubmodules = true;
   };
 
