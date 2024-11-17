From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xtreemfs: move `which` to `nativeBuildInputs`
Date: Sun, 17 Nov 2024 14:57:09 +0000
Message-ID: <356725.patch.392b7a8718e3@nixpkgs.nixlore.dev>
In-Reply-To: <356725@nixpkgs.nixlore.dev>
References: <356725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356725/commits/392b7a8718e3549b4e80820cf5a1ec58dc5bc5a7
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/xtreemfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/xtreemfs/default.nix b/pkgs/tools/filesystems/xtreemfs/default.nix
index 146663cc88b8..eed43270e18d 100644
--- a/pkgs/tools/filesystems/xtreemfs/default.nix
+++ b/pkgs/tools/filesystems/xtreemfs/default.nix
@@ -34,9 +34,9 @@ stdenv.mkDerivation {
     makeWrapper
     python3
     stripJavaArchivesHook
+    which
   ];
   buildInputs = [
-    which
     attr
   ];
 
