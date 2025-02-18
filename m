From: =?utf-8?q?Martin_Ha=CC=88cker?= <mhaecker@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] multipass: fix build against poco-1.14.1
Date: Tue, 18 Feb 2025 18:27:04 +0000
Message-ID: <383163.patch.33f6d24bad78@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163/commits/33f6d24bad78dd77d3085a5936d269504c0e8ee1
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multipass/multipassd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mu/multipass/multipassd.nix b/pkgs/by-name/mu/multipass/multipassd.nix
index 2cc6f9b6fb06..e328ca783914 100644
--- a/pkgs/by-name/mu/multipass/multipassd.nix
+++ b/pkgs/by-name/mu/multipass/multipassd.nix
@@ -24,6 +24,7 @@
   qt6,
   slang,
   stdenv,
+  utf8proc,
   xterm,
 }:
 
@@ -120,6 +121,7 @@ stdenv.mkDerivation {
     protobuf
     qt6.qtbase
     qt6.qtwayland
+    utf8proc
   ];
 
   nativeBuildInputs = [
