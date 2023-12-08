From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] darwin."10.13.6".libdispatch: Adopt
Date: Fri, 08 Dec 2023 22:33:51 +0000
Message-ID: <273017.patch.a755a3d9766a@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/a755a3d9766adfb8f6bb47e725f741c7fbea00cd
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/libdispatch/10.13.6.nix    | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libdispatch/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/libdispatch/10.13.6.nix
index 7f09e19f4cf7..304215cc8069 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libdispatch/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libdispatch/10.13.6.nix
@@ -1,4 +1,4 @@
-{ appleDerivation', stdenvNoCC }:
+{ lib, appleDerivation', stdenvNoCC }:
 
 appleDerivation' stdenvNoCC {
   dontConfigure = true;
@@ -36,4 +36,8 @@ appleDerivation' stdenvNoCC {
     os/object.h
     os/object_private.h
   '';
+
+  meta = {
+    maintainers = with lib.maintainers; [ toonn ];
+  };
 }
