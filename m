From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snoop: 0.4 -> 0.4.1
Date: Sat, 26 Oct 2024 02:49:16 +0000
Message-ID: <351329.patch.f0f876f674d7@nixpkgs.nixlore.dev>
In-Reply-To: <351329@nixpkgs.nixlore.dev>
References: <351329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351329/commits/f0f876f674d7b3aaa3fe6e1e8ea30b597d66ed45
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snoop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snoop/package.nix b/pkgs/by-name/sn/snoop/package.nix
index 3736427ef953..4cc1d0bb3394 100644
--- a/pkgs/by-name/sn/snoop/package.nix
+++ b/pkgs/by-name/sn/snoop/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snoop";
-  version = "0.4";
+  version = "0.4.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "philippun1";
     repo = "snoop";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-JrSUGxhlr4wCGoh589AkPRhNmfsi7msv9EO2k1pHlKY=";
+    hash = "sha256-v4+A0q04+THBJ+U5izICVhofXPEC3db73MzYonXcDvU=";
   };
 
   patchPhase = ''
