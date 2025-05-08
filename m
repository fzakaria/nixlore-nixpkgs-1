From: "Arjav Jain" <arjavjain0703@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add eslint
Date: Thu, 08 May 2025 06:01:33 +0000
Message-ID: <405132.patch.da320c888b75@nixpkgs.nixlore.dev>
In-Reply-To: <405132@nixpkgs.nixlore.dev>
References: <405132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405132/commits/da320c888b75b238eac0a0f3ef52c7cbe967987c
X-GitHub-Login: arjav0703
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index f09e80123c05..cf768d28c2bd 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -40,6 +40,7 @@
   livekit-libwebrtc,
   testers,
   writableTmpDirAsHomeHook,
+  eslint
 
   withGLES ? false,
   buildRemoteServer ? true,
